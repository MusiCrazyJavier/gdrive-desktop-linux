//! Lixeira do sistema no padrão freedesktop: o que some do Drive vai para lá, nunca é apagado.
//! No mesmo disco da pasta pessoal, a lixeira do usuário; noutro disco, a `.Trash-<uid>` da raiz
//! dele (como o gerenciador de arquivos faz, para não copiar entre discos).

use std::io::{self, Write};
use std::os::unix::fs::{DirBuilderExt, MetadataExt};
use std::path::{Path, PathBuf};

use percent_encoding::{AsciiSet, CONTROLS, utf8_percent_encode};
use rustix::fs::{CWD, RenameFlags, renameat_with};
use rustix::io::Errno;

/// O que a especificação manda codificar no `Path=` (além de controles): tudo menos `/`.
const PATH_SET: &AsciiSet = &CONTROLS
    .add(b' ')
    .add(b'"')
    .add(b'#')
    .add(b'%')
    .add(b'<')
    .add(b'>')
    .add(b'?')
    .add(b'`')
    .add(b'{')
    .add(b'}')
    .add(b'[')
    .add(b']')
    .add(b'\\')
    .add(b'^')
    .add(b'|');

#[derive(Debug, Clone)]
pub struct Trash {
    /// A lixeira do usuário (`$XDG_DATA_HOME/Trash`).
    home: PathBuf,
}

impl Trash {
    pub fn new(home: PathBuf) -> Trash {
        Trash { home }
    }

    /// A lixeira do usuário desta sessão.
    pub fn of_user() -> Trash {
        Trash::new(gdl_common::paths::Paths::from_env().data_home.join("Trash"))
    }

    /// Leva `path` (arquivo ou pasta) para a lixeira; devolve onde ele ficou.
    pub fn put(&self, path: &Path) -> io::Result<PathBuf> {
        let path = std::path::absolute(path)?;
        let device = std::fs::symlink_metadata(&path)?.dev();
        let in_home = self.home_device()? == device;
        let (dir, shown) = if in_home {
            (self.home.clone(), path.clone())
        } else {
            let top = mount_top(&path, device)?;
            let uid = rustix::process::getuid().as_raw();
            let shown = path.strip_prefix(&top).unwrap_or(&path).to_path_buf();
            (top.join(format!(".Trash-{uid}")), shown)
        };
        let (files, info) = (dir.join("files"), dir.join("info"));
        for d in [&dir, &files, &info] {
            std::fs::DirBuilder::new()
                .recursive(true)
                .mode(0o700)
                .create(d)?;
            check_private(d, in_home)?;
        }
        let name = path
            .file_name()
            .ok_or_else(|| io::Error::new(io::ErrorKind::InvalidInput, "caminho sem nome"))?
            .to_string_lossy()
            .into_owned();
        // O `.trashinfo` criado com `create_new` reserva o nome: dois ao mesmo tempo não colidem.
        for n in 1.. {
            let candidate = match n {
                1 => name.clone(),
                n => format!("{name}.{n}"),
            };
            let info_path = info.join(format!("{candidate}.trashinfo"));
            let mut file = match std::fs::File::options()
                .write(true)
                .create_new(true)
                .open(&info_path)
            {
                Ok(file) => file,
                Err(e) if e.kind() == io::ErrorKind::AlreadyExists => continue,
                Err(e) => return Err(e),
            };
            let date = gdl_common::time::local_iso_seconds(gdl_common::time::now_ms());
            let encoded = utf8_percent_encode(&shown.to_string_lossy(), PATH_SET).to_string();
            if let Err(e) = write!(file, "[Trash Info]\nPath={encoded}\nDeletionDate={date}\n") {
                let _ = std::fs::remove_file(&info_path);
                return Err(e);
            }
            let dest = files.join(&candidate);
            // `NOREPLACE` não sobrescreve um arquivo órfão já em `files/`; no sistema de arquivos
            // que não conhece a flag (FAT etc.), confere antes de renomear.
            let moved = match renameat_with(CWD, &path, CWD, &dest, RenameFlags::NOREPLACE) {
                Ok(()) => Ok(()),
                Err(Errno::EXIST) => {
                    let _ = std::fs::remove_file(&info_path);
                    continue;
                }
                Err(Errno::INVAL | Errno::NOSYS | Errno::OPNOTSUPP) => {
                    if std::fs::symlink_metadata(&dest).is_ok() {
                        let _ = std::fs::remove_file(&info_path);
                        continue;
                    }
                    std::fs::rename(&path, &dest)
                }
                Err(e) => Err(io::Error::from(e)),
            };
            if let Err(e) = moved {
                let _ = std::fs::remove_file(&info_path);
                return Err(e);
            }
            return Ok(dest);
        }
        unreachable!("o laço só sai por return")
    }

    /// O disco da lixeira do usuário (o da pasta mais próxima dela que existe).
    fn home_device(&self) -> io::Result<u64> {
        let existing = self
            .home
            .ancestors()
            .find(|p| p.exists())
            .unwrap_or(Path::new("/"));
        Ok(std::fs::metadata(existing)?.dev())
    }
}

/// A lixeira é uma pasta de verdade (não link) do usuário; a `.Trash-<uid>` de outro disco também
/// só dele: num disco compartilhado, outro usuário poderia tê-la criado antes para receber os
/// arquivos. (A da pasta pessoal pode ter as permissões que o sistema deu.) Aberta, ela é fechada;
/// se o sistema de arquivos ignora permissões (FAT, exFAT), ele também não guarda dono, e tudo
/// nele é de quem montou: ninguém mais poderia tê-la preparado.
fn check_private(dir: &Path, in_home: bool) -> io::Result<()> {
    use std::os::unix::fs::PermissionsExt;
    let mut m = std::fs::symlink_metadata(dir)?;
    let uid = rustix::process::getuid().as_raw();
    let open = |m: &std::fs::Metadata| !in_home && m.mode() & 0o077 != 0;
    if m.is_dir() && m.uid() == uid && open(&m) {
        let before = m.mode();
        // Um chmod recusado é o mesmo que ignorado: o modo não muda.
        let _ = std::fs::set_permissions(dir, std::fs::Permissions::from_mode(0o700));
        m = std::fs::symlink_metadata(dir)?;
        if m.mode() == before {
            return Ok(());
        }
    }
    if !m.is_dir() || m.uid() != uid || open(&m) {
        return Err(io::Error::new(
            io::ErrorKind::PermissionDenied,
            format!("lixeira insegura: {}", dir.display()),
        ));
    }
    Ok(())
}

/// A raiz do disco onde `path` está: a pasta mais alta ainda no mesmo dispositivo.
fn mount_top(path: &Path, device: u64) -> io::Result<PathBuf> {
    let mut top = path.to_path_buf();
    for ancestor in path.ancestors().skip(1) {
        if std::fs::metadata(ancestor)?.dev() != device {
            break;
        }
        top = ancestor.to_path_buf();
    }
    Ok(top)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_trash_that_is_a_symlink_is_refused() {
        let tmp = tempfile::tempdir().unwrap();
        let elsewhere = tmp.path().join("outro");
        std::fs::create_dir(&elsewhere).unwrap();
        std::os::unix::fs::symlink(&elsewhere, tmp.path().join("Trash")).unwrap();
        let trash = Trash::new(tmp.path().join("Trash"));
        std::fs::write(tmp.path().join("a.txt"), b"um").unwrap();

        assert!(trash.put(&tmp.path().join("a.txt")).is_err());
        assert!(
            tmp.path().join("a.txt").exists(),
            "o arquivo fica onde estava"
        );
        assert!(std::fs::read_dir(&elsewhere).unwrap().next().is_none());
    }

    /// Bug da revisão final: a `.Trash-<uid>` aberta para o grupo (como em pendrives FAT, onde
    /// o modo vem da montagem) era recusada, e nada ia para a lixeira do disco.
    #[test]
    fn an_open_trash_of_mine_is_closed_and_used() {
        use std::os::unix::fs::PermissionsExt;
        let tmp = tempfile::tempdir().unwrap();
        let dir = tmp.path().join(".Trash-1000");
        std::fs::create_dir(&dir).unwrap();
        std::fs::set_permissions(&dir, std::fs::Permissions::from_mode(0o755)).unwrap();

        check_private(&dir, false).unwrap();

        let mode = std::fs::metadata(&dir).unwrap().mode() & 0o777;
        assert_eq!(mode, 0o700);
    }

    #[test]
    fn files_and_folders_go_to_the_trash_with_their_info() {
        let tmp = tempfile::tempdir().unwrap();
        let trash = Trash::new(tmp.path().join("Trash"));
        let docs = tmp.path().join("Meus docs");
        std::fs::create_dir(&docs).unwrap();
        std::fs::write(docs.join("nota 1.txt"), b"um").unwrap();
        std::fs::write(tmp.path().join("nota 1.txt"), b"dois").unwrap();

        let first = trash.put(&docs.join("nota 1.txt")).unwrap();
        let second = trash.put(&tmp.path().join("nota 1.txt")).unwrap();
        let folder = trash.put(&docs).unwrap();

        assert_eq!(std::fs::read(&first).unwrap(), b"um");
        assert_eq!(
            std::fs::read(&second).unwrap(),
            b"dois",
            "nome repetido não sobrescreve"
        );
        assert_eq!(second.file_name().unwrap(), "nota 1.txt.2");
        assert!(folder.is_dir());
        assert!(!docs.exists());
        let info =
            std::fs::read_to_string(tmp.path().join("Trash/info/nota 1.txt.trashinfo")).unwrap();
        assert!(info.starts_with("[Trash Info]\nPath=/"), "{info}");
        assert!(info.contains("Meus%20docs/nota%201.txt"), "{info}");
        assert!(info.contains("DeletionDate="), "{info}");
    }

    #[test]
    fn an_orphan_file_in_the_trash_is_not_overwritten() {
        let tmp = tempfile::tempdir().unwrap();
        let trash = Trash::new(tmp.path().join("Trash"));
        let files = tmp.path().join("Trash/files");
        std::fs::create_dir_all(&files).unwrap();
        std::fs::write(files.join("nota.txt"), b"orca").unwrap();
        let source = tmp.path().join("nota.txt");
        std::fs::write(&source, b"nova").unwrap();

        let dest = trash.put(&source).unwrap();

        assert_eq!(dest.file_name().unwrap(), "nota.txt.2");
        assert_eq!(std::fs::read(files.join("nota.txt")).unwrap(), b"orca");
        assert_eq!(std::fs::read(&dest).unwrap(), b"nova");
        assert!(!source.exists());
    }
}
