//! Um par em ação: lê o computador, o Drive (pelo banco que o motor da conta mantém em dia) e o
//! último estado sincronizado, decide cada caminho (`decide`) e aplica.

use std::collections::{BTreeMap, BTreeSet, HashMap, HashSet};
use std::io::{self, Read};
use std::os::unix::fs::MetadataExt;
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex};
use std::time::{Duration, Instant, UNIX_EPOCH};

use gdl_common::gdocs::{Conversion, ConversionTarget};
use gdl_common::ignore::IgnoreRules;
use gdl_common::names::{fit, split_ext, to_local, to_remote};
use gdl_common::temp_files::is_local_only;
use gdl_common::time::now_ms;
use gdl_drive::client::{DriveClient, RemoteFile, SessionSlot};
use gdl_drive::model::Change;
use gdl_engine::cache::PeerSource;
use gdl_engine::errors::ErrorCategory;
use gdl_store::folders::{DeletePolicy, Pair, PairKind, PairState, StopReason, Synced};
use gdl_store::{
    HISTORY_COMPUTER_TRASH, HISTORY_DELETED, HISTORY_DOWNLOADED, HISTORY_DRIVE_TRASH,
    HISTORY_SYNCED, HISTORY_UPLOADED, HistoryRecord, Item, ItemId, ItemKind, Store,
};
use md5::{Digest, Md5};
use rustix::fs::{CWD, RenameFlags, renameat_with};
use tokio::io::AsyncWriteExt;

use crate::decide::{Action, Base, Side, decide};
use crate::guard;
use crate::trash::Trash;

#[derive(Debug, thiserror::Error)]
pub enum SyncError {
    #[error(transparent)]
    Store(#[from] gdl_store::StoreError),
    #[error(transparent)]
    Engine(#[from] gdl_engine::EngineError),
    #[error(transparent)]
    Drive(#[from] gdl_drive::client::DriveError),
    #[error("erro de arquivo local: {0}")]
    Io(#[from] std::io::Error),
    #[error("a pasta de cima ainda não existe no Drive")]
    NoParent,
    #[error("o caminho passa por um link simbólico")]
    Symlink,
    #[error("envio segurado: atividade suspeita nos arquivos")]
    Held,
}

pub type Result<T> = std::result::Result<T, SyncError>;

/// Fonte de trechos por vizinhos da rede local (lida a cada download; pode mudar em tempo real).
type PeerProvider = Arc<dyn Fn() -> Option<Arc<dyn PeerSource>> + Send + Sync>;

/// Uma comparação para quando nada mais muda (um conflito ou um renomear pede outra passada).
const MAX_PASSES: usize = 3;
/// O download chega num temporário ao lado (e oculto) e só então toma o lugar do arquivo.
const PART_SUFFIX: &str = ".gdl-part";

/// O que uma comparação fez.
#[derive(Debug, Default)]
pub struct Report {
    /// Ações aplicadas (sem contar "nada a fazer").
    pub applied: usize,
    /// Caminhos que falharam na última passada, com o erro; os outros seguem.
    pub failed: Vec<Failure>,
    /// Caminhos segurados pela vigilância de atividade suspeita (não são erros: sobem quando a
    /// pausa sair).
    pub held: Vec<String>,
    /// Itens locais que foram para a lixeira do sistema porque saíram do Drive.
    pub trashed: usize,
}

/// Um caminho do par que não sincronizou.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Failure {
    /// Relativo à pasta do par (vazio: a própria pasta).
    pub rel: String,
    pub category: ErrorCategory,
    pub message: String,
}

/// O que o Espelho grava além dos arquivos: o ponteiro de cada documento Google (com o e-mail da
/// conta) e cada atalho como link simbólico para o alvo na montagem.
pub struct Links {
    pub email: String,
    /// `<montagem>/.shortcut-targets-by-id`.
    pub shortcut_targets: PathBuf,
}

/// Confere cada arquivo antes de ele subir (`nome`, caminho): `false` segura o envio até a
/// próxima comparação (a vigia de atividade suspeita do motor, `Engine::screen_write`).
pub type Screen = Arc<dyn Fn(&str, &Path) -> bool + Send + Sync>;

/// Avisa um renomear local (`antigo`, `novo`) antes de ele ir ao Drive (a vigia de atividade
/// suspeita, `Engine::screen_rename`).
pub type RenameScreen = Arc<dyn Fn(&str, &str) + Send + Sync>;

/// O que um envio devolveu: o item do Drive, o arquivo local lido e a base nova.
struct Uploaded {
    file: RemoteFile,
    sent: Local,
    base_md5: Option<String>,
    remote_md5: Option<String>,
}

/// O `md5` da base de um ponteiro ou link gravado pelo app: ele nunca sobe, e vai para a lixeira
/// quando o item sai do Drive.
const LINK_MARK: &str = "gdl-link";

/// Tempo que uma exclusão local espera antes de ir à papelera do Drive: se o caminho voltar
/// nesse intervalo, o conteúdo novo atualiza o mesmo item remoto em vez de apagar e recriar.
pub const DEFAULT_DELETE_GRACE: Duration = Duration::from_secs(2 * 60);

pub struct FolderSync {
    store: Arc<Store>,
    client: Arc<DriveClient>,
    pair: Pair,
    trash: Trash,
    /// A palavra do sufixo de conflito, no idioma do sistema.
    conflict_word: String,
    /// Quantas exclusões o usuário confirmou: a próxima comparação aplica até esse tanto.
    deletes_confirmed: AtomicU64,
    /// Quanto esperar antes de mandar uma exclusão local para a lixeira do Drive.
    delete_grace: Duration,
    /// Primeiro instante em que cada caminho foi visto ausente localmente, à espera da graça.
    pending_deletes: Mutex<HashMap<String, Instant>>,
    /// Pede uma comparação ao laço (`run`) agora.
    pub(crate) wake: tokio::sync::Notify,
    /// Muda a cada troca do estado do par (para a interface).
    state_changed: tokio::sync::watch::Sender<PairState>,
    /// Quantos itens as comparações já mandaram para a lixeira do sistema (para o aviso: quem
    /// ouve avisa a diferença, e duas comparações seguidas não se perdem).
    trashed: tokio::sync::watch::Sender<usize>,
    /// Os caminhos relativos cujo emblema mudou desde `take_synced`: ficaram sincronizados ou
    /// entraram ou saíram da lista de falhas (para os emblemas;
    /// um caminho que some ou muda de nome o gerenciador de arquivos já redesenha sozinho).
    newly_synced: Mutex<Vec<String>>,
    /// Os caminhos que falharam na última comparação (emblema de erro e lista de erros).
    failed: Mutex<BTreeMap<String, Failure>>,
    /// Os caminhos segurados pela vigilância de atividade suspeita na última comparação.
    held: Mutex<BTreeSet<String>>,
    /// Avisa que `newly_synced` deixou de estar vazio.
    synced_notify: tokio::sync::Notify,
    links: Option<Links>,
    /// A raiz é um ponto de montagem agora (injetável nos testes).
    is_mount_point: fn(&Path) -> bool,
    /// A raiz está num volume de rede/FUSE (injetável nos testes).
    is_network: fn(&Path) -> bool,
    screen: Option<Screen>,
    rename_screen: Option<RenameScreen>,
    /// Subpastas (absolutas ou relativas à raiz do par) que não sobem nem descem. O que já
    /// estava no Drive vai para a lixeira; o que está no computador fica intacto.
    excluded_folders: Mutex<Vec<PathBuf>>,
    /// Regras no estilo `.gitignore` (`IgnoreRules`): o que casa fica fora da sincronização e
    /// não é apagado de nenhum dos lados.
    ignore_rules: Mutex<IgnoreRules>,
    /// Conversão dos Documentos Google para Office/OpenDocument (desligada: ponteiros/ignorados).
    docs_conversion: Mutex<Conversion>,
    /// Fonte de trechos por vizinhos da mesma conta na rede local (lida a cada download).
    peer_source: Option<PeerProvider>,
    /// Muda a cada linha nova do histórico persistente (a tela Historial atualiza).
    history_changed: tokio::sync::watch::Sender<u64>,
    /// Muda quando a lista de caminhos com falha muda (o serviço reemite `StatusChanged`).
    failures_changed: tokio::sync::watch::Sender<u64>,
}

impl FolderSync {
    pub fn new(
        store: Arc<Store>,
        client: Arc<DriveClient>,
        pair: Pair,
        trash: Trash,
        conflict_word: String,
    ) -> FolderSync {
        let state = pair.state;
        FolderSync {
            store,
            client,
            pair,
            trash,
            conflict_word,
            deletes_confirmed: AtomicU64::new(0),
            delete_grace: DEFAULT_DELETE_GRACE,
            pending_deletes: Mutex::default(),
            wake: tokio::sync::Notify::new(),
            state_changed: tokio::sync::watch::Sender::new(state),
            trashed: tokio::sync::watch::Sender::new(0),
            newly_synced: Mutex::default(),
            failed: Mutex::default(),
            held: Mutex::default(),
            synced_notify: tokio::sync::Notify::new(),
            links: None,
            is_mount_point: guard::is_mount_point,
            is_network: guard::network_fs,
            screen: None,
            rename_screen: None,
            excluded_folders: Mutex::default(),
            ignore_rules: Mutex::default(),
            docs_conversion: Mutex::new(Conversion::Off),
            peer_source: None,
            history_changed: tokio::sync::watch::Sender::new(0),
            failures_changed: tokio::sync::watch::Sender::new(0),
        }
    }

    /// Troca a espera antes de excluir no Drive (os testes encurtam ou desligam).
    pub fn with_delete_grace(mut self, grace: Duration) -> FolderSync {
        self.delete_grace = grace;
        self
    }

    /// Troca a conferência de ponto de montagem (os testes não montam discos).
    pub fn with_mount_check(mut self, check: fn(&Path) -> bool) -> FolderSync {
        self.is_mount_point = check;
        self
    }

    /// Troca a detecção de volume de rede (os testes não montam NFS/SMB).
    pub fn with_network_fs(mut self, check: fn(&Path) -> bool) -> FolderSync {
        self.is_network = check;
        self
    }

    /// A raiz está num volume de rede/FUSE (comparação periódica, sem inotify)?
    pub fn is_network(&self) -> bool {
        (self.is_network)(&self.pair.local)
    }

    /// Confere cada arquivo antes de ele subir (`Screen`).
    pub fn with_screen(mut self, screen: Screen) -> FolderSync {
        self.screen = Some(screen);
        self
    }

    /// Confere cada renomear local antes de confirmá-lo no Drive (`RenameScreen`).
    pub fn with_rename_screen(mut self, screen: RenameScreen) -> FolderSync {
        self.rename_screen = Some(screen);
        self
    }

    /// Subpastas fora da sincronização (`ExcludedFolders`).
    pub fn with_excluded_folders(self, paths: Vec<PathBuf>) -> FolderSync {
        *self.excluded_folders.lock().unwrap() = paths;
        self
    }

    /// Troca as subpastas excluídas e acorda o laço para reconciliar.
    pub fn set_excluded_folders(&self, paths: Vec<PathBuf>) {
        let mut current = self.excluded_folders.lock().unwrap();
        if *current != paths {
            *current = paths;
            drop(current);
            self.wake.notify_one();
        }
    }

    /// Fonte de trechos por vizinhos da rede local (normalmente o cache do motor da conta).
    pub fn with_peer_source(mut self, source: PeerProvider) -> FolderSync {
        self.peer_source = Some(source);
        self
    }

    /// Regras de exclusão por padrão (`IgnoreRules`).
    pub fn with_ignore_rules(self, patterns: Vec<String>) -> FolderSync {
        *self.ignore_rules.lock().unwrap() = IgnoreRules::new(&patterns);
        self
    }

    /// Troca as regras de exclusão e acorda o laço para reconciliar.
    pub fn set_ignore_rules(&self, patterns: Vec<String>) {
        let next = IgnoreRules::new(&patterns);
        let mut current = self.ignore_rules.lock().unwrap();
        if *current != next {
            *current = next;
            drop(current);
            self.wake.notify_one();
        }
    }

    fn ignore_rules(&self) -> IgnoreRules {
        self.ignore_rules.lock().unwrap().clone()
    }

    /// Formato dos Documentos Google convertidos (Office/OpenDocument; `Off` mantém ponteiros).
    pub fn with_docs_conversion(self, conversion: Conversion) -> FolderSync {
        *self.docs_conversion.lock().unwrap() = conversion;
        self
    }

    /// Troca a conversão ao vivo e acorda o laço para reconciliar com as regras novas.
    pub fn set_docs_conversion(&self, conversion: Conversion) {
        let mut current = self.docs_conversion.lock().unwrap();
        if *current != conversion {
            *current = conversion;
            drop(current);
            self.wake.notify_one();
        }
    }

    fn conversion(&self) -> Conversion {
        *self.docs_conversion.lock().unwrap()
    }

    /// Extensão/MIME editável de um Documento Google convertido, se a conversão o atinge.
    fn converted_target(&self, item: &Item) -> Option<ConversionTarget> {
        match &item.kind {
            ItemKind::GoogleDoc { mime } => self.conversion().target(mime),
            _ => None,
        }
    }

    /// Identidade remota do Documento Google convertido (o md5 local é outro: o do arquivo
    /// exportado).
    fn base_remote_md5(&self, item: &Item) -> Option<String> {
        self.converted_target(item).map(|_| remote_rev(item))
    }

    /// O lado do Drive de um item; um Documento Google convertido se compara pela revisão
    /// nativa, não por um md5 que o Drive não tem.
    fn remote_side(&self, item: &Item) -> Side {
        match item.kind {
            ItemKind::Folder => Side::Dir,
            _ => Side::File {
                size: item.remote_size,
                mtime_ns: item.modified_ms * 1_000_000,
                md5: match self.converted_target(item) {
                    Some(_) => Some(remote_rev(item)),
                    None => item.md5.clone(),
                },
            },
        }
    }

    /// As exclusões que valem neste par, como caminhos relativos à raiz dele.
    fn excluded_rel_paths(&self) -> Vec<String> {
        let local = &self.pair.local;
        self.excluded_folders
            .lock()
            .unwrap()
            .iter()
            .filter_map(|p| excluded_rel(p, local).map(str::to_owned))
            .collect()
    }

    /// `rel` (relativo à raiz do par) está dentro de uma subpasta excluída nas opções.
    pub fn is_excluded(&self, rel: &str) -> bool {
        let local = &self.pair.local;
        self.excluded_folders
            .lock()
            .unwrap()
            .iter()
            .any(|p| excluded_rel(p, local).is_some_and(|ex| inside(rel, ex)))
    }

    /// Grava também os documentos Google e os atalhos (o Espelho).
    pub fn with_links(mut self, links: Links) -> FolderSync {
        self.links = Some(links);
        self
    }

    pub fn pair(&self) -> &Pair {
        &self.pair
    }

    pub(crate) fn store(&self) -> &Store {
        &self.store
    }

    /// Muda a cada linha nova do histórico persistente deste par.
    pub fn history_changes(&self) -> tokio::sync::watch::Receiver<u64> {
        self.history_changed.subscribe()
    }

    /// Grava uma linha do histórico (a tela Historial) e acorda quem a mostra.
    #[allow(clippy::too_many_arguments)]
    fn note_history(
        &self,
        rel: &str,
        name: &str,
        size: u64,
        category: &str,
        action: &str,
        item_id: &str,
        mime: &str,
        is_dir: bool,
    ) {
        let record = HistoryRecord {
            time_ms: now_ms(),
            name: name.to_owned(),
            path: self.pair.local.join(rel).display().to_string(),
            size,
            category: category.into(),
            action: action.into(),
            item_id: item_id.to_owned(),
            mime: mime.to_owned(),
            is_dir,
        };
        match self.store.record_history(&record) {
            Ok(()) => self.history_changed.send_modify(|v| *v += 1),
            Err(e) => {
                tracing::warn!(pair = self.pair.id, rel, erro = %e, "histórico de sincronização")
            }
        }
    }

    /// O usuário confirmou as exclusões que a comparação segurou (`PairState::ConfirmDeletes`).
    pub fn confirm_deletes(&self) -> Result<()> {
        if let PairState::ConfirmDeletes(n) = self.state()? {
            self.deletes_confirmed.store(n, Ordering::Relaxed);
            self.set_state(PairState::Active)?;
            self.wake.notify_one();
        }
        Ok(())
    }

    /// Avisa a cada troca de estado do par.
    pub fn state_changes(&self) -> tokio::sync::watch::Receiver<PairState> {
        self.state_changed.subscribe()
    }

    /// Avisa a cada comparação que mandou itens para a lixeira do sistema, com o total até aqui.
    pub fn trashed_changes(&self) -> tokio::sync::watch::Receiver<usize> {
        self.trashed.subscribe()
    }

    /// Quantos caminhos do computador ainda não foram para o Drive como estão aqui (novos ou
    /// mudados desde a última sincronização).
    pub async fn pending_uploads(&self) -> Result<usize> {
        // Sem a pasta não há o que enviar (o que estava nela não está mais aqui).
        if !self.pair.local.exists() {
            return Ok(0);
        }
        let v = self.view().await?;
        let pending = v
            .locals
            .iter()
            .filter(|(rel, l)| v.bases.get(*rel).is_none_or(|b| !l.matches(b)));
        Ok(pending.count())
    }

    /// Os caminhos cujo emblema mudou desde a última chamada.
    pub fn take_synced(&self) -> Vec<PathBuf> {
        let rels = std::mem::take(&mut *self.newly_synced.lock().unwrap());
        rels.iter().map(|rel| self.path(rel)).collect()
    }

    /// `rel` falhou na última comparação.
    pub fn has_failed(&self, rel: &str) -> bool {
        self.failed.lock().unwrap().contains_key(rel)
    }

    /// Os caminhos que falharam na última comparação, em ordem.
    pub fn failures(&self) -> Vec<Failure> {
        self.failed.lock().unwrap().values().cloned().collect()
    }

    /// Quantos caminhos falharam na última comparação.
    pub fn failure_count(&self) -> usize {
        self.failed.lock().unwrap().len()
    }

    /// `rel` está segurado pela vigilância de atividade suspeita.
    pub fn has_held(&self, rel: &str) -> bool {
        self.held.lock().unwrap().contains(rel)
    }

    /// Os caminhos segurados pela vigilância de atividade suspeita, em ordem.
    pub fn held(&self) -> Vec<String> {
        self.held.lock().unwrap().iter().cloned().collect()
    }

    /// Avisa quando a lista de caminhos com falha muda (contagem ou quais).
    pub fn failure_changes(&self) -> tokio::sync::watch::Receiver<u64> {
        self.failures_changed.subscribe()
    }

    /// "Tentar de novo": compara agora, sem esperar a próxima mudança.
    pub fn retry(&self) {
        self.wake.notify_one();
    }

    /// Guarda os caminhos que falharam agora; os que entraram ou saíram da lista mudam de emblema.
    fn remember_failed(&self, report: &Report) {
        // A raiz (`""`) tem emblema próprio, pelo estado do par.
        let now: BTreeMap<String, Failure> = report
            .failed
            .iter()
            .filter(|f| !f.rel.is_empty())
            .map(|f| (f.rel.clone(), f.clone()))
            .collect();
        let changed: Vec<String> = {
            let mut failed = self.failed.lock().unwrap();
            let changed = failed
                .keys()
                .filter(|rel| !now.contains_key(*rel))
                .chain(now.keys().filter(|rel| !failed.contains_key(*rel)))
                .cloned()
                .collect();
            *failed = now;
            changed
        };
        if !changed.is_empty() {
            self.failures_changed.send_modify(|n| *n += 1);
        }
        self.emblems_changed(changed);
    }

    /// Guarda os caminhos segurados agora (a lista própria, fora dos erros).
    fn remember_held(&self, report: &Report) {
        let now: BTreeSet<String> = report.held.iter().cloned().collect();
        let mut held = self.held.lock().unwrap();
        if *held != now {
            *held = now;
            self.failures_changed.send_modify(|n| *n += 1);
        }
    }

    /// Avisa quem redesenha os emblemas (`take_synced`).
    fn emblems_changed(&self, rels: impl IntoIterator<Item = String>) {
        let mut synced = self.newly_synced.lock().unwrap();
        let was_empty = synced.is_empty();
        synced.extend(rels);
        if was_empty && !synced.is_empty() {
            self.synced_notify.notify_one();
        }
    }

    /// Termina quando há caminhos novos para `take_synced`.
    pub async fn synced_ready(&self) {
        self.synced_notify.notified().await;
    }

    fn state(&self) -> Result<PairState> {
        let this = self.store.pair(self.pair.id)?;
        Ok(this.map_or(PairState::Active, |p| p.state))
    }

    /// Grava o estado só quando ele muda.
    fn set_state(&self, state: PairState) -> Result<()> {
        if self.state()? != state {
            self.store.set_pair_state(self.pair.id, state)?;
            self.state_changed.send_replace(state);
        }
        Ok(())
    }

    /// Compara os dois lados e aplica o que mudou. Com a pasta do computador inacessível, o par
    /// para (`PairState::Stopped`) sem tocar em nada: nunca é tratado como "tudo excluído".
    pub async fn reconcile(&self) -> Result<Report> {
        if matches!(self.state(), Ok(PairState::Stopped(StopReason::Paused))) {
            return Ok(Report::default());
        }
        if let Some(reason) = guard::root_problem(&self.pair.local).or(self.unmounted()?) {
            tracing::warn!(pair = self.pair.id, ?reason, "pasta do par inacessível");
            self.set_state(PairState::Stopped(reason))?;
            return Ok(Report::default());
        }
        let mut report = Report::default();
        for _ in 0..MAX_PASSES {
            report.failed.clear();
            report.held.clear();
            match self.pass(&mut report).await {
                Ok(true) => {}
                Ok(false) => break,
                // Algo lá dentro não se deixa ler: sem ver tudo, nada é comparado.
                Err(SyncError::Io(e)) if e.kind() == io::ErrorKind::PermissionDenied => {
                    tracing::warn!(pair = self.pair.id, "pasta ilegível no par: {e}");
                    self.set_state(PairState::Stopped(StopReason::NoPermission))?;
                    report.failed.push(Failure {
                        rel: String::new(),
                        category: folder_category(ErrorCategory::NoPermission),
                        message: e.to_string(),
                    });
                    break;
                }
                Err(e) => return Err(e),
            }
        }
        if report.trashed > 0 {
            self.trashed.send_modify(|total| *total += report.trashed);
        }
        self.remember_failed(&report);
        self.remember_held(&report);
        Ok(report)
    }

    /// Uma passada; verdadeiro se outra é necessária.
    async fn pass(&self, report: &mut Report) -> Result<bool> {
        let mut v = self.view().await?;
        // Renomear ou mover num lado vira o mesmo no outro (sem novo envio nem download).
        if self.follow_local_renames(&v).await? | self.follow_remote_renames(&v)? {
            return Ok(true);
        }
        let paths: BTreeSet<String> = v
            .locals
            .keys()
            .chain(v.remotes.keys())
            .chain(v.bases.keys())
            .chain(v.links.keys().filter(|rel| self.is_excluded(rel)))
            .chain(v.link_bases.keys().filter(|rel| self.is_excluded(rel)))
            .cloned()
            .collect();
        let mut plan = vec![];
        for rel in paths {
            match self.plan(&v, &rel).await {
                Ok(Action::Nothing) => {}
                Ok(action) => plan.push((rel, action)),
                Err(e) => self.failed(report, rel, e),
            }
        }
        let is_delete = |a: &Action| matches!(a, Action::TrashLocal | Action::TrashRemote);
        // Excluir uma pasta nas opções é uma decisão explícita: não entra na trava de exclusão
        // em massa e é aplicada mesmo quando outra exclusão qualquer espera confirmação. A
        // limpeza de cópias de uma conversão que mudou também não é exclusão do usuário.
        let deletes = plan
            .iter()
            .filter(|(rel, a)| {
                is_delete(a) && !self.is_excluded(rel) && !v.stale_docs.contains(rel)
            })
            .count();
        // A confirmação vale para o tanto que o usuário viu, e só uma vez.
        let confirmed = self.deletes_confirmed.swap(0, Ordering::Relaxed);
        let held = guard::is_mass_delete(deletes, v.bases.len()) && deletes as u64 > confirmed;
        if held {
            // O resto segue; as exclusões esperam o usuário (exceto as pastas excluídas nas opções).
            plan.retain(|(rel, a)| !is_delete(a) || self.is_excluded(rel));
        }
        self.set_state(match held {
            true => PairState::ConfirmDeletes(deletes as u64),
            false => PairState::Active,
        })?;
        for (rel, action) in plan {
            if v.gone.as_deref().is_some_and(|g| inside(&rel, g)) {
                continue;
            }
            if self.is_excluded(&rel) && !matches!(action, Action::TrashRemote | Action::ForgetBase)
            {
                v.again = true;
                continue;
            }
            match self.apply(&mut v, &rel, action).await {
                Ok(()) => report.applied += 1,
                Err(e) => self.failed(report, rel, e),
            }
        }
        self.write_links(&v, report);
        report.trashed += v.trashed;
        Ok(v.again)
    }

    fn failed(&self, report: &mut Report, rel: String, e: SyncError) {
        // Envio segurado pela vigia de atividade suspeita não é falha do arquivo: a pausa já
        // aparece no estado e no aviso da conta, e a próxima comparação (quando a pausa sair)
        // tenta de novo. Listar milhares de caminhos "segurados" enchia a lista de erros.
        if matches!(e, SyncError::Held) {
            tracing::debug!(pair = self.pair.id, rel, "envio segurado pela vigia");
            report.held.push(rel);
            return;
        }
        tracing::warn!(pair = self.pair.id, rel, "falha ao sincronizar: {e}");
        let category = folder_category(match &e {
            SyncError::Drive(e) => ErrorCategory::of(e),
            SyncError::Engine(e) => ErrorCategory::of_engine(e),
            _ => ErrorCategory::Unknown,
        });
        report.failed.push(Failure {
            rel,
            category,
            message: e.to_string(),
        });
    }

    async fn view(&self) -> Result<View> {
        let root = self.pair.local.clone();
        let excluded_rels = self.excluded_rel_paths();
        let ignore = self.ignore_rules();
        let locals = {
            let ignore = ignore.clone();
            tokio::task::spawn_blocking(move || scan(&root, &excluded_rels, &ignore))
                .await
                .map_err(io::Error::other)??
        };
        let conversion = self.conversion();
        let has_links = self.links.is_some();
        let tree = remote_tree(&self.store, &self.pair.remote_id, self.pair.kind)?;
        let mut remotes = BTreeMap::new();
        let mut links = BTreeMap::new();
        // Documentos Google convertíveis por pasta de cima: o nome local troca a extensão do
        // ponteiro pela do formato editável e é desempatado com os demais itens da pasta.
        let mut convertible: BTreeMap<String, Vec<Item>> = BTreeMap::new();
        let mut used: HashMap<String, HashSet<String>> = HashMap::new();
        let mut gdocs: HashSet<ItemId> = HashSet::new();
        for (rel, item) in tree {
            let (parent, name) = match rel.rsplit_once('/') {
                Some((parent, name)) => (parent.to_string(), name.to_string()),
                None => (String::new(), rel.clone()),
            };
            match &item.kind {
                ItemKind::File | ItemKind::Folder => {
                    used.entry(parent).or_default().insert(name);
                    remotes.insert(rel, item);
                }
                ItemKind::GoogleDoc { mime } => {
                    gdocs.insert(item.id.clone());
                    if conversion.target(mime).is_some() {
                        convertible.entry(parent).or_default().push(item);
                    } else if has_links {
                        used.entry(parent).or_default().insert(name);
                        links.insert(rel, item);
                    }
                }
                ItemKind::Shortcut { .. } if has_links => {
                    used.entry(parent).or_default().insert(name);
                    links.insert(rel, item);
                }
                _ => {}
            }
        }
        for (parent, mut docs) in convertible {
            docs.sort_by(|a, b| (a.created_ms, &a.id.0).cmp(&(b.created_ms, &b.id.0)));
            let names = used.entry(parent.clone()).or_default();
            for item in docs {
                let ItemKind::GoogleDoc { mime } = &item.kind else {
                    continue;
                };
                let Some(target) = conversion.target(mime) else {
                    continue;
                };
                let candidate = converted_file_name(&item.remote_name, target.extension);
                let name = unique_name(candidate, names);
                let rel = match parent.is_empty() {
                    true => name,
                    false => format!("{parent}/{name}"),
                };
                remotes.insert(rel, item);
            }
        }
        let (mut link_bases, mut bases): (BTreeMap<_, _>, BTreeMap<_, _>) = self
            .store
            .synced_of(self.pair.id)?
            .into_iter()
            .map(|s| (s.rel_path.clone(), s))
            .partition(|(_, s)| s.md5.as_deref() == Some(LINK_MARK));
        // O que casa `IgnoreRules` fica fora dos dois lados: nunca é baixado, enviado nem
        // apagado (as `ExcludedFolders` continuam tendo a precedência delas).
        let ignored =
            |rel: &str, is_dir: bool| !self.is_excluded(rel) && ignore.ignored(rel, is_dir);
        let mut locals = locals;
        locals.retain(|rel, l| {
            !links.contains_key(rel) && !link_bases.contains_key(rel) && !ignored(rel, l.is_dir)
        });
        remotes.retain(|rel, item| !ignored(rel, item.kind == ItemKind::Folder));
        links.retain(|rel, _| !ignored(rel, false));
        bases.retain(|rel, b| !ignored(rel, b.is_dir));
        link_bases.retain(|rel, _| !ignored(rel, false));
        // Cópias locais de Documentos Google convertidos que já não estão no formato atual (ou
        // que deixaram de ser convertidos): limpar sozinhas não conta como exclusão em massa.
        let stale_docs: BTreeSet<String> = bases
            .iter()
            .filter(|(rel, b)| {
                b.remote_md5.is_some()
                    && gdocs.contains(&b.item_id)
                    && !remotes.get(*rel).is_some_and(|r| r.id == b.item_id)
            })
            .map(|(rel, _)| rel.clone())
            .collect();
        let root = (String::new(), self.pair.remote_id.0.clone());
        let dirs = remotes
            .iter()
            .filter(|(_, item)| item.kind == ItemKind::Folder)
            .map(|(rel, item)| (rel.clone(), item.id.0.clone()))
            .chain([root])
            .collect();
        Ok(View {
            locals,
            remotes,
            bases,
            links,
            link_bases,
            dirs,
            gone: None,
            again: false,
            trashed: 0,
            stale_docs,
        })
    }

    /// No computador, o caminho novo sem base tem o inode de uma base cujo caminho sumiu: o mesmo
    /// renomear (ou mover) é feito no Drive.
    async fn follow_local_renames(&self, v: &View) -> Result<bool> {
        let vanished: HashMap<u64, &Synced> = v
            .bases
            .values()
            .filter(|b| !v.locals.contains_key(&b.rel_path))
            .map(|b| (b.inode, b))
            .collect();
        let mut moved = false;
        for (rel, local) in &v.locals {
            let Some(base) = vanished.get(&local.inode).filter(|b| local.matches(b)) else {
                continue;
            };
            let Some(item) = v
                .remotes
                .get(&base.rel_path)
                .filter(|i| i.id == base.item_id)
            else {
                continue;
            };
            if v.bases.contains_key(rel) || v.remotes.contains_key(rel) {
                continue;
            }
            let Ok(new_parent) = v.parent_id(rel) else {
                continue;
            };
            if let Some(screen) = &self.rename_screen {
                screen(last(&base.rel_path), last(rel));
            }
            // Um Documento Google convertido perde a extensão local ao voltar para o nome do
            // Drive; os demais arquivos sobem com o nome completo.
            let name = match self.converted_target(item) {
                Some(target) => to_remote(without_extension(last(rel), target.extension)),
                None => to_remote(last(rel)),
            };
            let old_parent = item.parent.as_ref().map(|p| p.0.as_str());
            let other_folder = old_parent != Some(new_parent);
            let renamed = self
                .client
                .rename_move(
                    &item.id.0,
                    (name != item.remote_name).then_some(name.as_str()),
                    other_folder.then_some(new_parent),
                    old_parent.filter(|_| other_folder),
                )
                .await;
            match renamed {
                Ok(r) => {
                    let remote_md5 = base.remote_md5.as_ref().map(|_| remote_rev_file(&r));
                    self.remember(r)?;
                    self.store
                        .rename_synced(self.pair.id, &base.rel_path, rel)?;
                    if let Some(rev) = remote_md5 {
                        self.store
                            .set_synced_remote_md5(self.pair.id, rel, Some(&rev))?;
                    }
                    moved = true;
                }
                // Sem o renomear, a passada envia o novo e manda o antigo para a lixeira.
                Err(e) => tracing::warn!(pair = self.pair.id, rel, "renomear no Drive: {e}"),
            }
        }
        Ok(moved)
    }

    /// No Drive, o ID de uma base está noutro caminho: o mesmo renomear é feito aqui.
    fn follow_remote_renames(&self, v: &View) -> Result<bool> {
        let mut moved = false;
        let remote_paths: HashMap<&ItemId, &String> = v
            .remotes
            .iter()
            .map(|(rel, item)| (&item.id, rel))
            .collect();
        for base in v.bases.values() {
            if self.is_excluded(&base.rel_path) {
                continue;
            }
            let Some(&to) = remote_paths.get(&base.item_id) else {
                continue;
            };
            let Some(item_to) = v.remotes.get(to) else {
                continue;
            };
            // Trocar o formato da conversão também muda a extensão de todos os Documentos
            // Google: não é um renomear, e a cópia antiga é limpa pelo caminho normal.
            if let Some(target) = self.converted_target(item_to)
                && !base.rel_path.ends_with(&format!(".{}", target.extension))
            {
                continue;
            }
            if self.is_excluded(to) {
                continue;
            }
            let parent_here = to
                .rsplit_once('/')
                .is_none_or(|(p, _)| v.locals.get(p).is_some_and(|l| l.is_dir));
            let free = !v.bases.contains_key(to) && !v.locals.contains_key(to);
            let unchanged = v
                .locals
                .get(&base.rel_path)
                .is_some_and(|l| l.matches(base));
            if *to == base.rel_path
                || !(parent_here && free && unchanged)
                || self.beneath(to).is_err()
                || self.beneath(&base.rel_path).is_err()
            {
                continue;
            }
            let renamed = renameat_with(
                CWD,
                self.path(&base.rel_path),
                CWD,
                self.path(to),
                RenameFlags::NOREPLACE,
            );
            match renamed {
                Ok(()) => {
                    let remote_md5 = base.remote_md5.as_ref().map(|_| remote_rev(item_to));
                    self.store.rename_synced(self.pair.id, &base.rel_path, to)?;
                    if let Some(rev) = remote_md5 {
                        self.store
                            .set_synced_remote_md5(self.pair.id, to, Some(&rev))?;
                    }
                    moved = true;
                }
                Err(e) => tracing::warn!(pair = self.pair.id, to, "renomear aqui: {e}"),
            }
        }
        Ok(moved)
    }

    /// O que fazer com um caminho.
    async fn plan(&self, v: &View, rel: &str) -> Result<Action> {
        if self.is_excluded(rel) {
            return Ok(
                if v.remotes.contains_key(rel) || v.links.contains_key(rel) {
                    Action::TrashRemote
                } else if v.bases.contains_key(rel) || v.link_bases.contains_key(rel) {
                    Action::ForgetBase
                } else {
                    Action::Nothing
                },
            );
        }
        let local = v.locals.get(rel).copied();
        let remote = v.remotes.get(rel);
        let base = v.bases.get(rel);
        // O md5 local só é lido quando a decisão depende dele (ver `Side::File`).
        let need_md5 = local.is_some_and(|l| {
            !l.is_dir
                && match base {
                    Some(b) => !l.matches(b),
                    None => remote.is_some_and(|r| r.kind != ItemKind::Folder),
                }
        });
        let md5 = match need_md5 {
            true => Some(self.md5(rel).await?),
            false => None,
        };
        let local_side = local.map_or(Side::Absent, |l| l.side(md5));
        let remote_side = remote.map_or(Side::Absent, |r| self.remote_side(r));
        let base_side = base.map(Base::from);
        let action = decide(
            &local_side,
            &remote_side,
            base_side.as_ref(),
            self.pair.direction,
        );
        let action = v.keep_dirs(rel, action);
        if action == Action::TrashRemote {
            if self.pair.delete_policy == DeletePolicy::Keep {
                self.clear_pending_delete(rel);
                return Ok(Action::Nothing);
            }
            if self.hold_delete(rel) {
                return Ok(Action::Nothing);
            }
        } else {
            self.clear_pending_delete(rel);
        }
        Ok(action)
    }

    /// Segura uma exclusão local durante a janela de graça. Devolve `true` enquanto ela
    /// ainda espera; uma exclusão já confirmada pelo usuário não espera de novo.
    fn hold_delete(&self, rel: &str) -> bool {
        if self.delete_grace.is_zero() {
            return false;
        }
        if self.deletes_confirmed.load(Ordering::Relaxed) > 0
            || matches!(self.state(), Ok(PairState::ConfirmDeletes(_)))
        {
            return false;
        }
        let now = Instant::now();
        let mut pending = self.pending_deletes.lock().unwrap();
        match pending.get(rel).copied() {
            None => {
                pending.insert(rel.to_owned(), now);
                true
            }
            Some(since) => now.saturating_duration_since(since) < self.delete_grace,
        }
    }

    fn clear_pending_delete(&self, rel: &str) {
        self.pending_deletes.lock().unwrap().remove(rel);
    }

    /// Quanto falta para a próxima exclusão em espera poder ir para a lixeira do Drive.
    pub(crate) fn pending_delete_wait(&self) -> Option<Duration> {
        if self.delete_grace.is_zero() {
            return None;
        }
        let now = Instant::now();
        self.pending_deletes
            .lock()
            .unwrap()
            .values()
            .filter_map(|since| {
                let elapsed = now.saturating_duration_since(*since);
                (elapsed < self.delete_grace).then(|| self.delete_grace - elapsed)
            })
            .min()
    }

    /// Aplica `action` a um caminho.
    async fn apply(&self, v: &mut View, rel: &str, action: Action) -> Result<()> {
        let local = v.locals.get(rel).copied();
        let remote = v.remotes.get(rel).cloned();
        let path = self.path(rel);
        if matches!(
            action,
            Action::Download | Action::CreateLocalDir | Action::TrashLocal | Action::Conflict
        ) {
            self.beneath(rel)?;
        }
        match action {
            Action::Nothing => {}
            Action::UpdateBase => {
                let (l, r) = (local.expect("lado local"), remote.expect("lado do Drive"));
                let base_md5 = match self.converted_target(&r) {
                    Some(_) => Some(self.md5(rel).await?),
                    None => r.md5.clone(),
                };
                let remote_md5 = self.base_remote_md5(&r);
                self.put(rel, &r.id.0, l, base_md5, remote_md5)?;
            }
            Action::ForgetBase => self.forget(v, rel)?,
            Action::Upload => {
                let existing = remote.as_ref().map(|r| r.id.0.as_str());
                let Uploaded {
                    file: r,
                    sent,
                    base_md5,
                    remote_md5,
                } = self.upload(v, rel, existing, to_remote(last(rel))).await?;
                let mime = r.mime_type.clone();
                self.put(rel, &r.id, sent, base_md5, remote_md5)?;
                self.note_history(
                    rel,
                    last(rel),
                    sent.size,
                    HISTORY_SYNCED,
                    HISTORY_UPLOADED,
                    &r.id,
                    &mime,
                    false,
                );
            }
            Action::UploadAsConflict => {
                let name = self.conflict_name(&to_remote(last(rel)), 0);
                let uploaded = self.upload(v, rel, None, name.clone()).await?;
                // A versão do Drive fica no caminho. A base guarda o conteúdo que o computador
                // acabou de subir, não o md5 da versão remota: na próxima edição local os dois
                // lados voltam a parecer diferentes e a edição sobe como outro conflito, sem
                // sobrescrever o arquivo original do Drive (o modo backup nunca traz o Drive).
                let kept = remote.expect("lado do Drive");
                let mut base_md5 = uploaded.base_md5;
                if base_md5.is_none() && self.converted_target(&kept).is_some() {
                    base_md5 = Some(self.md5(rel).await?);
                }
                let remote_md5 = self.base_remote_md5(&kept);
                let mime = uploaded.file.mime_type.clone();
                self.put(rel, &kept.id.0, uploaded.sent, base_md5, remote_md5)?;
                self.note_history(
                    rel,
                    &name,
                    uploaded.sent.size,
                    HISTORY_SYNCED,
                    HISTORY_UPLOADED,
                    &uploaded.file.id,
                    &mime,
                    false,
                );
            }
            Action::Download => {
                let r = remote.expect("lado do Drive");
                match self.download(&path, &r, local).await? {
                    Some((l, local_md5)) => {
                        let mime = item_mime(&r).to_owned();
                        let id = r.id.0.clone();
                        let base_md5 = match self.converted_target(&r) {
                            Some(_) => Some(local_md5),
                            None => r.md5.clone(),
                        };
                        let remote_md5 = self.base_remote_md5(&r);
                        self.put(rel, &id, l, base_md5, remote_md5)?;
                        self.note_history(
                            rel,
                            last(rel),
                            l.size,
                            HISTORY_SYNCED,
                            HISTORY_DOWNLOADED,
                            &id,
                            &mime,
                            false,
                        );
                    }
                    // O arquivo mudou durante o download: a próxima passada decide de novo.
                    None => v.again = true,
                }
            }
            Action::CreateRemoteDir => {
                let parent = v.parent_id(rel)?.to_owned();
                let r = self
                    .client
                    .create_folder(&parent, &to_remote(last(rel)), None)
                    .await?;
                let id = r.id.clone();
                v.dirs.insert(rel.into(), id.clone());
                self.remember(r)?;
                self.put(rel, &id, local.expect("lado local"), None, None)?;
            }
            Action::CreateLocalDir => {
                std::fs::create_dir(&path)?;
                let made = Local::existing(&path)?;
                self.put(rel, &remote.expect("lado do Drive").id.0, made, None, None)?;
            }
            Action::TrashRemote => {
                self.clear_pending_delete(rel);
                let item = remote.as_ref().or_else(|| v.links.get(rel));
                let id = item.expect("lado do Drive").id.0.clone();
                let (size, mime, is_dir) = item.map_or((0, String::new(), false), |i| {
                    (i.size, item_mime(i).to_owned(), i.kind == ItemKind::Folder)
                });
                let r = self.client.set_trashed(&id, true).await?;
                self.remember(r)?;
                self.note_history(
                    rel,
                    last(rel),
                    size,
                    HISTORY_DELETED,
                    HISTORY_DRIVE_TRASH,
                    &id,
                    &mime,
                    is_dir,
                );
                self.forget(v, rel)?;
            }
            Action::TrashLocal => {
                if Local::stat(&path)? == local {
                    self.trash.put(&path)?;
                    let item_id = v
                        .bases
                        .get(rel)
                        .map(|b| b.item_id.0.clone())
                        .unwrap_or_default();
                    let (size, is_dir) = local.map_or((0, false), |l| (l.size, l.is_dir));
                    self.note_history(
                        rel,
                        last(rel),
                        size,
                        HISTORY_DELETED,
                        HISTORY_COMPUTER_TRASH,
                        &item_id,
                        "",
                        is_dir,
                    );
                    self.forget(v, rel)?;
                    v.trashed += 1;
                } else {
                    v.again = true;
                }
            }
            Action::Conflict => {
                self.set_aside(&path)?;
                v.again = true;
            }
        }
        Ok(())
    }

    async fn upload(
        &self,
        v: &View,
        rel: &str,
        existing: Option<&str>,
        name: String,
    ) -> Result<Uploaded> {
        let path = self.path(rel);
        if self
            .screen
            .as_ref()
            .is_some_and(|screen| !screen(last(rel), &path))
        {
            return Err(SyncError::Held);
        }
        let sent = Local::existing(&path)?;
        let session = KvSession {
            store: &self.store,
            key: format!("folders:{}:{rel}", self.pair.id),
            stamp: format!("{}:{}", sent.size, sent.mtime_ns),
        };
        let modified_ms = sent.mtime_ns / 1_000_000;
        // Só o envio por cima de um Documento Google convertido converte de volta para o formato
        // nativo; um arquivo novo (inclusive cópia de conflito) sobe como binário comum.
        let target = existing.and_then(|id| {
            v.remotes
                .get(rel)
                .filter(|r| r.id.0 == id)
                .and_then(|r| self.converted_target(r))
        });
        let r = match (existing, target) {
            (Some(id), Some(target)) => {
                self.client
                    .upload_converted(id, &path, target.mime, modified_ms, &session)
                    .await?
            }
            (Some(id), None) => {
                self.client
                    .upload_update(id, &path, modified_ms, &session)
                    .await?
            }
            (None, _) => {
                self.client
                    .upload_new(v.parent_id(rel)?, &name, &path, modified_ms, &session, None)
                    .await?
            }
        };
        let remote_md5 = target.map(|_| remote_rev_file(&r));
        let base_md5 = match target {
            // A exportação/importação não devolve o md5 do arquivo local: a base guarda o md5
            // local e a revisão remota separadamente.
            Some(_) => Some(self.md5(rel).await?),
            None => {
                // O servidor devolve o tamanho e o md5 do que guardou; conferir com o arquivo
                // local evita registrar uma base que não corresponde ao conteúdo enviado.
                if let Some(size) = r.size
                    && size != sent.size
                {
                    return Err(io::Error::other(format!(
                        "tamanho enviado não confere: {size} != {}",
                        sent.size
                    ))
                    .into());
                }
                if let Some(expected) = r.md5.as_deref() {
                    let got = self.md5(rel).await?;
                    if got != expected.to_ascii_lowercase() {
                        return Err(io::Error::other(format!(
                            "md5 enviado não confere: {got} != {expected}"
                        ))
                        .into());
                    }
                }
                r.md5.clone()
            }
        };
        self.remember(r.clone())?;
        Ok(Uploaded {
            file: r,
            sent,
            base_md5,
            remote_md5,
        })
    }

    /// Tenta baixar o arquivo inteiro de um vizinho da mesma conta e conferir o MD5 informado
    /// pelo Drive antes de trocar `path`. `None` significa que o vizinho não serviu (ou o
    /// arquivo local mudou no meio): quem chamou segue pelo Drive.
    async fn download_from_peer(
        &self,
        path: &Path,
        item: &Item,
        expected: Option<Local>,
    ) -> Result<Option<(Local, String)>> {
        let Some(peer) = self.peer_source.as_ref().and_then(|source| source()) else {
            return Ok(None);
        };
        let Some(md5) = item.md5.as_deref() else {
            return Ok(None);
        };
        if item.kind != ItemKind::File || item.remote_size == 0 {
            return Ok(None);
        }
        let name = path.file_name().unwrap_or_default().to_string_lossy();
        let part = path.with_file_name(format!(".{name}{PART_SUFFIX}"));
        let result: Result<Option<(Local, String)>> = async {
            match std::fs::remove_file(&part) {
                Err(e) if e.kind() != io::ErrorKind::NotFound => return Err(e.into()),
                _ => {}
            }
            let mut file = tokio::fs::OpenOptions::new()
                .write(true)
                .create_new(true)
                .custom_flags(rustix::fs::OFlags::NOFOLLOW.bits() as i32)
                .open(&part)
                .await?;
            let mut received = 0u64;
            let mut hasher = Md5::new();
            const CHUNK: u64 = 1024 * 1024;
            while received < item.remote_size {
                let end = (received + CHUNK).min(item.remote_size);
                let Some(piece) = peer
                    .read_range(&item.id.0, md5, item.remote_size, received, end)
                    .await
                else {
                    return Err(SyncError::Io(io::Error::other(
                        "trecho indisponível no vizinho",
                    )));
                };
                if piece.len() as u64 != end - received {
                    return Err(SyncError::Io(io::Error::other("tamanho errado no vizinho")));
                }
                hasher.update(&piece);
                file.write_all(&piece).await?;
                received = end;
            }
            file.sync_all().await?;
            let got = gdl_common::hex(&hasher.finalize());
            if got != md5.to_ascii_lowercase() {
                return Err(SyncError::Io(io::Error::other(
                    "md5 do vizinho não confere",
                )));
            }
            let modified = UNIX_EPOCH + Duration::from_millis(item.modified_ms.max(0) as u64);
            file.into_std().await.set_modified(modified)?;
            if Local::stat(path)? != expected {
                let _ = std::fs::remove_file(&part);
                return Ok(None);
            }
            std::fs::rename(&part, path)?;
            Ok(Some((Local::existing(path)?, got)))
        }
        .await;
        match result {
            Ok(local) => {
                if local.is_none() {
                    let _ = std::fs::remove_file(&part);
                }
                Ok(local)
            }
            Err(e) => {
                let _ = std::fs::remove_file(&part);
                tracing::debug!(erro = %e, "download pelo vizinho falhou; usa o Drive");
                Ok(None)
            }
        }
    }

    /// Baixa `item` para `path` se o computador ainda está como em `expected`; devolve o
    /// arquivo novo e o md5 do que foi baixado, ou `None` se ele mudou nesse meio-tempo.
    async fn download(
        &self,
        path: &Path,
        item: &Item,
        expected: Option<Local>,
    ) -> Result<Option<(Local, String)>> {
        if let Some(local) = self.download_from_peer(path, item, expected).await? {
            return Ok(Some(local));
        }
        let converted = self.converted_target(item);
        let name = path.file_name().unwrap_or_default().to_string_lossy();
        let part = path.with_file_name(format!(".{name}{PART_SUFFIX}"));
        let result = async {
            // Um temporário largado (ou plantado como link) sai antes; o novo é criado sem seguir
            // links e sem abrir nada que já exista.
            match std::fs::remove_file(&part) {
                Err(e) if e.kind() != io::ErrorKind::NotFound => return Err(e.into()),
                _ => {}
            }
            let mut file = tokio::fs::OpenOptions::new()
                .write(true)
                .create_new(true)
                .custom_flags(rustix::fs::OFlags::NOFOLLOW.bits() as i32)
                .open(&part)
                .await?;
            let mut received = 0u64;
            let mut hasher = Md5::new();
            if let Some(target) = converted {
                // Documento Google: o conteúdo vem da exportação no formato editável, sem
                // tamanho/md5 no metadado nativo para conferir.
                let mut body = self.client.export_stream(&item.id.0, target.mime).await?;
                while let Some(piece) = body.chunk().await? {
                    received = received.saturating_add(piece.len() as u64);
                    hasher.update(&piece);
                    file.write_all(&piece).await?;
                }
            } else if item.remote_size > 0 {
                let mut body = self
                    .client
                    .download_stream(&item.id.0, 0, item.remote_size)
                    .await?;
                while let Some(piece) = body.chunk().await? {
                    received = received.saturating_add(piece.len() as u64);
                    hasher.update(&piece);
                    file.write_all(&piece).await?;
                }
            }
            file.sync_all().await?;
            let got = gdl_common::hex(&hasher.finalize());
            if converted.is_none() {
                // O Drive informa tamanho e md5 antes do download; conferir os dois antes de
                // trocar o arquivo evita gravar como "sincronizado" uma resposta truncada ou
                // alterada.
                if received != item.remote_size {
                    return Err(io::Error::other(format!(
                        "download truncado: {} de {} bytes",
                        received, item.remote_size
                    ))
                    .into());
                }
                if let Some(expected) = item.md5.as_deref()
                    && got != expected.to_ascii_lowercase()
                {
                    return Err(io::Error::other(format!(
                        "md5 do download não confere: {got} != {expected}"
                    ))
                    .into());
                }
            }
            let modified = UNIX_EPOCH + Duration::from_millis(item.modified_ms.max(0) as u64);
            file.into_std().await.set_modified(modified)?;
            if Local::stat(path)? != expected {
                std::fs::remove_file(&part)?;
                return Ok(None);
            }
            std::fs::rename(&part, path)?;
            Ok(Some((Local::existing(path)?, got)))
        }
        .await;
        if result.is_err() {
            let _ = std::fs::remove_file(&part);
        }
        result
    }

    /// Tira a versão do computador do caminho, com o sufixo de conflito, sem sobrescrever nada.
    fn set_aside(&self, path: &Path) -> Result<()> {
        let name = path.file_name().unwrap_or_default().to_string_lossy();
        let mut n = 0;
        loop {
            let aside = path.with_file_name(self.conflict_name(&name, n));
            match renameat_with(CWD, path, CWD, &aside, RenameFlags::NOREPLACE) {
                Err(rustix::io::Errno::EXIST) => n += 1,
                done => return Ok(done.map_err(io::Error::from)?),
            }
        }
    }

    /// `nome (conflito AAAA-MM-DD HHhMM).ext`, com um número a partir do segundo.
    fn conflict_name(&self, name: &str, n: u32) -> String {
        let (stem, ext) = split_ext(name);
        let stamp = gdl_common::time::local_conflict_stamp(gdl_common::time::now_ms());
        let word = &self.conflict_word;
        let suffix = match n {
            0 => format!(" ({word} {stamp}){ext}"),
            n => format!(" ({word} {stamp} {}){ext}", n + 1),
        };
        fit(stem, &suffix)
    }

    async fn md5(&self, rel: &str) -> Result<String> {
        let path = self.path(rel);
        let digest = tokio::task::spawn_blocking(move || -> io::Result<String> {
            let mut file = std::fs::File::open(path)?;
            let (mut hasher, mut buf) = (Md5::new(), vec![0; 256 * 1024]);
            loop {
                match file.read(&mut buf)? {
                    0 => break,
                    n => hasher.update(&buf[..n]),
                }
            }
            Ok(gdl_common::hex(&hasher.finalize()))
        })
        .await
        .map_err(io::Error::other)??;
        Ok(digest)
    }

    /// Grava no banco o item como o Drive o devolveu, pelo mesmo caminho das mudanças lidas.
    fn remember(&self, r: RemoteFile) -> Result<()> {
        gdl_engine::changes::apply_changes(&self.store, vec![Change::Upsert(Box::new(r))])?;
        Ok(())
    }

    fn put(
        &self,
        rel: &str,
        id: &str,
        l: Local,
        md5: Option<String>,
        remote_md5: Option<String>,
    ) -> Result<()> {
        let synced = Synced {
            rel_path: rel.into(),
            item_id: ItemId(id.into()),
            is_dir: l.is_dir,
            size: l.size,
            mtime_ns: l.mtime_ns,
            inode: l.inode,
            md5,
            remote_md5,
        };
        self.store.put_synced(self.pair.id, &[synced])?;
        self.emblems_changed([rel.to_owned()]);
        Ok(())
    }

    /// Esquece o caminho (e o que há abaixo, que a passada pula).
    fn forget(&self, v: &mut View, rel: &str) -> Result<()> {
        self.store.forget_synced(self.pair.id, rel)?;
        v.gone = Some(rel.into());
        Ok(())
    }

    /// Nenhuma pasta entre a raiz do par e `rel` é link simbólico: o que se escreve ali não sai
    /// do par (a varredura não segue links, então o Drive pode ter um caminho "através" de um).
    fn beneath(&self, rel: &str) -> Result<()> {
        let mut dir = self.pair.local.clone();
        let parent = rel.rsplit_once('/').map_or("", |(parent, _)| parent);
        for part in parent.split('/').filter(|p| !p.is_empty()) {
            dir.push(part);
            if !std::fs::symlink_metadata(&dir)?.is_dir() {
                return Err(SyncError::Symlink);
            }
        }
        Ok(())
    }

    fn path(&self, rel: &str) -> PathBuf {
        self.pair.local.join(rel)
    }

    /// Grava os ponteiros e links que faltam ou mudaram e manda para a lixeira os dos itens que
    /// saíram do Drive.
    fn write_links(&self, v: &View, report: &mut Report) {
        let Some(links) = &self.links else {
            return;
        };
        for (rel, item) in &v.links {
            if self.is_excluded(rel) {
                continue;
            }
            match self.write_link(links, rel, item, v.link_bases.contains_key(rel)) {
                Ok(true) => report.applied += 1,
                Ok(false) => {}
                Err(e) => self.failed(report, rel.clone(), e),
            }
        }
        for rel in v
            .link_bases
            .keys()
            .filter(|rel| !v.links.contains_key(*rel) && !self.is_excluded(rel))
        {
            let path = self.path(rel);
            let gone = match std::fs::symlink_metadata(&path) {
                Ok(_) => self.trash.put(&path).map(drop),
                Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(()),
                Err(e) => Err(e),
            };
            match gone
                .map_err(SyncError::from)
                .and_then(|()| Ok(self.store.forget_synced(self.pair.id, rel)?))
            {
                Ok(()) => report.applied += 1,
                Err(e) => self.failed(report, rel.clone(), e),
            }
        }
    }

    /// A raiz já foi um ponto de montagem e não é mais: o disco saiu e ficou só a pasta vazia
    /// onde ele montava (que nunca é "tudo excluído"). A marca fica no banco da conta.
    fn unmounted(&self) -> Result<Option<StopReason>> {
        let key = format!("folders.mount-root.{}", self.pair.id);
        if (self.is_mount_point)(&self.pair.local) {
            if self.store.kv_get(&key)?.is_none() {
                self.store.kv_set(&key, "1")?;
            }
            return Ok(None);
        }
        Ok(self.store.kv_get(&key)?.map(|_| StopReason::Missing))
    }

    /// Abre lugar para regravar um ponteiro ou link: um link é do app e sai; outra coisa (o
    /// usuário pôs um arquivo de verdade no lugar) vai para a lixeira, nunca se apaga.
    fn clear_for_link(&self, path: &Path, existing: Option<std::fs::Metadata>) -> Result<()> {
        match existing {
            Some(m) if m.is_symlink() => std::fs::remove_file(path)?,
            Some(_) => {
                self.trash.put(path)?;
            }
            None => {}
        }
        Ok(())
    }

    /// Grava o ponteiro ou link de `item` em `rel`; verdadeiro se mudou algo. O que o usuário pôs
    /// no mesmo lugar (sem base de link) fica como está.
    fn write_link(&self, links: &Links, rel: &str, item: &Item, known: bool) -> Result<bool> {
        self.beneath(rel)?;
        let path = self.path(rel);
        let existing = std::fs::symlink_metadata(&path).ok();
        if existing.is_some() && !known {
            return Ok(false);
        }
        let changed = match &item.kind {
            ItemKind::GoogleDoc { mime } => {
                let json = gdl_engine::gdocs::pointer_json(&item.id.0, mime, &links.email);
                // Um ponteiro já gravado (`known`) só muda com o item: o tamanho basta, sem reler.
                let same = existing
                    .as_ref()
                    .is_some_and(|m| m.is_file() && m.len() == json.len() as u64);
                if !same {
                    self.clear_for_link(&path, existing)?;
                    std::fs::write(&path, json)?;
                }
                !same
            }
            ItemKind::Shortcut { target_id, .. } => {
                let target = self.store.get(target_id)?;
                let name = target.map_or_else(|| target_id.0.clone(), |t| t.local_name);
                let wanted = links.shortcut_targets.join(&target_id.0).join(name);
                let same = std::fs::read_link(&path).is_ok_and(|t| t == wanted);
                if !same {
                    self.clear_for_link(&path, existing)?;
                    std::os::unix::fs::symlink(&wanted, &path)?;
                }
                !same
            }
            ItemKind::File | ItemKind::Folder => false,
        };
        if !known {
            let base = Synced {
                rel_path: rel.into(),
                item_id: item.id.clone(),
                is_dir: false,
                size: 0,
                mtime_ns: 0,
                inode: 0,
                md5: Some(LINK_MARK.into()),
                remote_md5: None,
            };
            self.store.put_synced(self.pair.id, &[base])?;
        }
        Ok(changed)
    }
}

/// Os três lados de uma passada, mais o que ela já fez.
struct View {
    locals: BTreeMap<String, Local>,
    remotes: BTreeMap<String, Item>,
    bases: BTreeMap<String, Synced>,
    /// Documentos Google e atalhos do Drive (só no Espelho), e as bases dos já gravados.
    links: BTreeMap<String, Item>,
    link_bases: BTreeMap<String, Synced>,
    /// IDs das pastas do Drive pelo caminho (`""` é a do par), inclusive as criadas agora.
    dirs: HashMap<String, String>,
    /// O último caminho resolvido por inteiro (pasta na lixeira, base esquecida): os caminhos
    /// vêm em ordem, então o que está abaixo dele vem logo em seguida.
    gone: Option<String>,
    again: bool,
    /// Quantos itens locais esta passada mandou para a lixeira do sistema.
    trashed: usize,
    /// Cópias locais de Documentos Google cuja conversão mudou (limpeza sem trava de exclusão).
    stale_docs: BTreeSet<String>,
}

impl View {
    fn parent_id(&self, rel: &str) -> Result<&str> {
        let parent = rel.rsplit_once('/').map_or("", |(parent, _)| parent);
        self.dirs
            .get(parent)
            .map(String::as_str)
            .ok_or(SyncError::NoParent)
    }

    /// Uma pasta apagada de um lado não leva junto o que é novo do outro: ela é recriada.
    fn keep_dirs(&self, rel: &str, action: Action) -> Action {
        match action {
            Action::TrashLocal
                if self.locals.get(rel).is_some_and(|l| l.is_dir)
                    && under(&self.locals, rel)
                        .any(|(p, l)| self.bases.get(p).is_none_or(|b| !l.matches(b))) =>
            {
                Action::CreateRemoteDir
            }
            Action::TrashRemote
                if self
                    .remotes
                    .get(rel)
                    .is_some_and(|r| r.kind == ItemKind::Folder)
                    && under(&self.remotes, rel).any(|(p, r)| {
                        self.bases
                            .get(p)
                            .is_none_or(|b| r.kind == ItemKind::File && r.md5 != b.md5)
                    }) =>
            {
                Action::CreateLocalDir
            }
            other => other,
        }
    }
}

/// Um arquivo ou pasta do computador.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
struct Local {
    is_dir: bool,
    size: u64,
    mtime_ns: i64,
    inode: u64,
}

impl Local {
    fn of(m: &std::fs::Metadata) -> Local {
        Local {
            is_dir: m.is_dir(),
            size: if m.is_dir() { 0 } else { m.len() },
            mtime_ns: m.mtime() * 1_000_000_000 + m.mtime_nsec(),
            inode: m.ino(),
        }
    }

    fn existing(path: &Path) -> io::Result<Local> {
        Ok(Local::of(&std::fs::symlink_metadata(path)?))
    }

    fn stat(path: &Path) -> io::Result<Option<Local>> {
        match std::fs::symlink_metadata(path) {
            Ok(m) => Ok(Some(Local::of(&m))),
            Err(e) if e.kind() == io::ErrorKind::NotFound => Ok(None),
            Err(e) => Err(e),
        }
    }

    fn side(&self, md5: Option<String>) -> Side {
        match self.is_dir {
            true => Side::Dir,
            false => Side::File {
                size: self.size,
                mtime_ns: self.mtime_ns,
                md5,
            },
        }
    }

    /// Continua como na base (pasta é pasta; arquivo com o mesmo tamanho e data).
    fn matches(&self, b: &Synced) -> bool {
        self.is_dir == b.is_dir
            && (self.is_dir || (self.size, self.mtime_ns) == (b.size, b.mtime_ns))
    }
}

/// O upload retomável guardado no banco: sobrevive a uma queda e só vale para o arquivo como
/// estava (tamanho e data) quando a sessão começou.
struct KvSession<'a> {
    store: &'a Store,
    key: String,
    stamp: String,
}

impl SessionSlot for KvSession<'_> {
    fn load(&self) -> Option<String> {
        let saved = self.store.kv_get(&self.key).ok()??;
        let (stamp, url) = saved.split_once('|')?;
        (stamp == self.stamp).then(|| url.to_owned())
    }

    fn store(&self, url: Option<&str>) {
        let value = url.map_or_else(String::new, |u| format!("{}|{u}", self.stamp));
        if let Err(e) = self.store.kv_set(&self.key, &value) {
            tracing::warn!(key = self.key, "sessão de envio não guardada: {e}");
        }
    }
}

/// Arquivos e pastas sob `root` (sem atalhos simbólicos nem arquivos especiais), pelo caminho
/// relativo. Uma pasta ilegível falha a varredura: ausente, ela iria para a lixeira do Drive.
fn scan(
    root: &Path,
    excluded_rels: &[String],
    ignore: &IgnoreRules,
) -> io::Result<BTreeMap<String, Local>> {
    let mut out = BTreeMap::new();
    let walker = walkdir::WalkDir::new(root)
        .min_depth(1)
        .into_iter()
        .filter_entry(|e| {
            if !e.file_name().to_str().is_some_and(|n| !ignored(n)) {
                return false;
            }
            if let Some(rel) = e.path().strip_prefix(root).ok().and_then(Path::to_str)
                && (excluded_rels.iter().any(|ex| inside(rel, ex))
                    || ignore.ignored(rel, e.file_type().is_dir()))
            {
                return false;
            }
            true
        });
    for entry in walker {
        let entry = entry?;
        let kind = entry.file_type();
        if !kind.is_dir() && !kind.is_file() {
            continue;
        }
        let Some(rel) = entry.path().strip_prefix(root).ok().and_then(Path::to_str) else {
            continue;
        };
        out.insert(
            rel.to_owned(),
            Local::of(&std::fs::symlink_metadata(entry.path())?),
        );
    }
    Ok(out)
}

/// O que um par tem no Drive, pelo caminho relativo: tudo abaixo de `root` menos os nomes que
/// ficam só no computador e, no Espelho, a pasta de apoio "Computadores" (que fica na montagem).
pub fn remote_tree(store: &Store, root: &ItemId, kind: PairKind) -> Result<Vec<(String, Item)>> {
    let all = store.descendants(root)?;
    let support = match kind {
        PairKind::Mirror => store.computers_folder()?,
        _ => None,
    };
    let support = support.and_then(|s| all.iter().find(|(_, i)| i.id == s).map(|(r, _)| r.clone()));
    Ok(all
        .into_iter()
        .filter(|(rel, _)| {
            !ignored(last(rel)) && support.as_deref().is_none_or(|s| !inside(rel, s))
        })
        .collect())
}

/// Nomes que ficam só no computador: travas e temporários, os downloads em curso e lixeiras.
fn ignored(name: &str) -> bool {
    is_local_only(name) || name.ends_with(PART_SUFFIX) || name.starts_with(".Trash-")
}

impl From<&Synced> for Base {
    fn from(b: &Synced) -> Base {
        Base {
            is_dir: b.is_dir,
            size: b.size,
            mtime_ns: b.mtime_ns,
            md5: b.md5.clone(),
            remote_md5: b.remote_md5.clone(),
        }
    }
}

fn last(rel: &str) -> &str {
    rel.rsplit_once('/').map_or(rel, |(_, name)| name)
}

/// Revisão do Documento Google no Drive (muda a cada edição ou renomear).
fn remote_rev(item: &Item) -> String {
    remote_rev_fields(item.version, item.modified_ms)
}

fn remote_rev_file(file: &RemoteFile) -> String {
    remote_rev_fields(file.version, file.modified_ms)
}

fn remote_rev_fields(version: u64, modified_ms: i64) -> String {
    format!("v{version}-{modified_ms}")
}

/// `name` sem a extensão `extension` (sem diferenciar maiúsculas), se ela estiver no fim.
fn without_extension<'a>(name: &'a str, extension: &str) -> &'a str {
    let suffix = format!(".{extension}");
    match name.len().checked_sub(suffix.len()) {
        Some(cut)
            if name.is_char_boundary(cut) && name[cut..].eq_ignore_ascii_case(suffix.as_str()) =>
        {
            &name[..cut]
        }
        _ => name,
    }
}

/// Nome local de um Documento Google convertido: `nome` sanitizado mais a extensão do formato.
fn converted_file_name(remote_name: &str, extension: &str) -> String {
    let local = to_local(remote_name);
    fit(&local, &format!(".{extension}"))
}

/// `candidate` se ainda não foi usado na pasta; senão `stem (1).ext`, `stem (2).ext`…
fn unique_name(candidate: String, used: &mut HashSet<String>) -> String {
    if used.insert(candidate.clone()) {
        return candidate;
    }
    let (stem, ext) = split_ext(&candidate);
    let mut n = 1u32;
    loop {
        let name = fit(stem, &format!(" ({n}){ext}"));
        if used.insert(name.clone()) {
            return name;
        }
        n += 1;
    }
}

/// O tipo do item para o ícone da tela Historial.
fn item_mime(item: &Item) -> &str {
    match &item.kind {
        ItemKind::Folder => "application/vnd.google-apps.folder",
        ItemKind::GoogleDoc { mime } => mime,
        ItemKind::Shortcut { target_mime, .. } => target_mime,
        ItemKind::File => "",
    }
}

/// A exclusão `path` como caminho relativo à raiz `local` do par; `None` se for vazia (a própria
/// raiz) ou estiver fora dele.
fn excluded_rel<'a>(path: &'a Path, local: &Path) -> Option<&'a str> {
    let rel = if path.is_absolute() {
        path.strip_prefix(local).ok()?.to_str()?
    } else {
        path.to_str()?
    };
    let rel = rel.trim_matches('/');
    (!rel.is_empty()).then_some(rel)
}

/// `rel` é `dir` ou está abaixo dele.
fn inside(rel: &str, dir: &str) -> bool {
    rel.strip_prefix(dir)
        .is_some_and(|rest| rest.is_empty() || rest.starts_with('/'))
}

/// O que está abaixo de `dir` num mapa por caminho (as chaves abaixo dele são contíguas).
fn under<'a, V>(
    map: &'a BTreeMap<String, V>,
    dir: &str,
) -> impl Iterator<Item = (&'a String, &'a V)> {
    let prefix = format!("{dir}/");
    map.range(prefix.clone()..)
        .take_while(move |(p, _)| p.starts_with(&prefix))
}

/// A categoria que a janela de erros mostra para uma falha das pastas do computador: o texto de
/// "sem permissão" fala da cópia no Lost and Found, que elas não fazem (o arquivo continua na
/// pasta), então a permissão negada tem categoria própria.
fn folder_category(category: ErrorCategory) -> ErrorCategory {
    match category {
        ErrorCategory::NoPermission => ErrorCategory::LocalNoPermission,
        ErrorCategory::LostAndFound => ErrorCategory::Unknown,
        category => category,
    }
}

#[cfg(test)]
mod tests {
    use std::path::PathBuf;
    use std::time::Duration;

    use gdl_drive::oauth::{AccessTokenProvider, AuthError};
    use gdl_drive::retry::Backoff;
    use gdl_fake_drive::{FakeDrive, Fault, TEST_ACCESS_TOKEN};
    use gdl_store::ItemId;
    use gdl_store::folders::{Direction, PairKind};

    use super::*;

    const MIB: usize = 1024 * 1024;

    struct Token;

    #[async_trait::async_trait]
    impl AccessTokenProvider for Token {
        async fn access_token(&self) -> std::result::Result<String, AuthError> {
            Ok(TEST_ACCESS_TOKEN.into())
        }

        async fn refresh_now(&self, _stale: &str) -> std::result::Result<String, AuthError> {
            Ok(TEST_ACCESS_TOKEN.into())
        }
    }

    fn client(fake: &FakeDrive, tries: u32) -> Arc<DriveClient> {
        Arc::new(
            DriveClient::new(fake.base_url(), fake.upload_url(), Arc::new(Token)).with_backoff(
                Backoff {
                    base: Duration::from_millis(1),
                    max: Duration::from_millis(4),
                    tries,
                },
            ),
        )
    }

    /// Um Drive simulado com a pasta "Pasta", o banco indexado e uma pasta local ligada a ela.
    struct World {
        fake: FakeDrive,
        _tmp: tempfile::TempDir,
        store: Arc<Store>,
        local: PathBuf,
        trash_dir: PathBuf,
        folder: String,
        pair: Pair,
    }

    impl World {
        async fn new() -> World {
            let fake = FakeDrive::start().await;
            let folder = fake.add_folder(&fake.root_id(), "Pasta");
            let tmp = tempfile::tempdir().unwrap();
            let store = Arc::new(Store::open(&tmp.path().join("db.sqlite")).unwrap());
            gdl_engine::indexer::initial_index(&store, &client(&fake, 8))
                .await
                .unwrap();
            let local = tmp.path().join("Local");
            std::fs::create_dir(&local).unwrap();
            let id = store
                .add_pair(
                    &local,
                    &ItemId(folder.clone()),
                    PairKind::Folder,
                    Direction::TwoWay,
                )
                .unwrap();
            let pair = store
                .pairs()
                .unwrap()
                .into_iter()
                .find(|p| p.id == id)
                .unwrap();
            World {
                trash_dir: tmp.path().join("Trash"),
                fake,
                _tmp: tmp,
                store,
                local,
                folder,
                pair,
            }
        }

        /// Uma pasta só de descida (`DownloadOnly`) ligada à pasta "Pasta".
        async fn download_only() -> World {
            let mut w = World::new().await;
            w.store.remove_pair(w.pair.id).unwrap();
            let id = w
                .store
                .add_pair(
                    &w.local,
                    &ItemId(w.folder.clone()),
                    PairKind::Folder,
                    Direction::DownloadOnly,
                )
                .unwrap();
            w.pair = w.store.pair(id).unwrap().unwrap();
            w
        }

        /// Um backup só de subida (o modo `UploadOnly`) ligado à pasta "Pasta".
        async fn upload_only() -> World {
            let mut w = World::new().await;
            w.store.remove_pair(w.pair.id).unwrap();
            let id = w
                .store
                .add_pair(
                    &w.local,
                    &ItemId(w.folder.clone()),
                    PairKind::Folder,
                    Direction::UploadOnly,
                )
                .unwrap();
            w.pair = w.store.pair(id).unwrap().unwrap();
            w
        }

        /// O Espelho do Meu Drive inteiro (a raiz do Drive simulado) em `Local`.
        async fn mirror() -> World {
            let mut w = World::new().await;
            w.store.remove_pair(w.pair.id).unwrap();
            let root = w
                .store
                .by_inode(gdl_store::Inode::ROOT)
                .unwrap()
                .unwrap()
                .id;
            let id = w
                .store
                .add_pair(&w.local, &root, PairKind::Mirror, Direction::TwoWay)
                .unwrap();
            w.pair = w.store.pair(id).unwrap().unwrap();
            w
        }

        fn sync_with(&self, tries: u32) -> FolderSync {
            FolderSync::new(
                self.store.clone(),
                client(&self.fake, tries),
                self.pair.clone(),
                Trash::new(self.trash_dir.clone()),
                "conflito".into(),
            )
            .with_links(Links {
                email: "eu@exemplo.com".into(),
                shortcut_targets: PathBuf::from("/montagem/.shortcut-targets-by-id"),
            })
            .with_delete_grace(Duration::ZERO)
        }

        /// Traz as mudanças do Drive para o banco, como o motor da conta faz.
        async fn refresh(&self) {
            let key = gdl_engine::indexer::START_PAGE_TOKEN;
            let token = self.store.kv_get(key).unwrap().unwrap();
            let (changes, next) = client(&self.fake, 8).changes(&token).await.unwrap();
            gdl_engine::changes::apply_changes(&self.store, changes).unwrap();
            self.store.kv_set(key, &next).unwrap();
        }

        async fn reconcile(&self) -> Report {
            self.refresh().await;
            let report = self.sync_with(8).reconcile().await.unwrap();
            assert!(report.failed.is_empty(), "{:?}", report.failed);
            report
        }

        /// Como uma pasta do computador de verdade (sem `Links`: Documentos Google só entram
        /// pela conversão).
        fn sync_plain_with(&self, tries: u32) -> FolderSync {
            FolderSync::new(
                self.store.clone(),
                client(&self.fake, tries),
                self.pair.clone(),
                Trash::new(self.trash_dir.clone()),
                "conflito".into(),
            )
            .with_delete_grace(Duration::ZERO)
        }

        async fn reconcile_as(&self, conversion: Conversion) -> Report {
            self.refresh().await;
            let report = self
                .sync_with(8)
                .with_docs_conversion(conversion)
                .reconcile()
                .await
                .unwrap();
            assert!(report.failed.is_empty(), "{:?}", report.failed);
            report
        }

        async fn reconcile_plain_as(&self, conversion: Conversion) -> Report {
            self.refresh().await;
            let report = self
                .sync_plain_with(8)
                .with_docs_conversion(conversion)
                .reconcile()
                .await
                .unwrap();
            assert!(report.failed.is_empty(), "{:?}", report.failed);
            report
        }

        fn write(&self, rel: &str, bytes: &[u8]) {
            let path = self.local.join(rel);
            std::fs::create_dir_all(path.parent().unwrap()).unwrap();
            std::fs::write(path, bytes).unwrap();
        }

        fn read(&self, rel: &str) -> Vec<u8> {
            std::fs::read(self.local.join(rel)).unwrap()
        }

        /// O arquivo vivo `name` no Drive (há de ser um só).
        fn remote(&self, name: &str) -> String {
            let found = self.fake.find_live(name);
            assert_eq!(found.len(), 1, "{name} no Drive: {found:?}");
            found[0].clone()
        }

        fn local_names(&self) -> Vec<String> {
            let mut names: Vec<_> = std::fs::read_dir(&self.local)
                .unwrap()
                .map(|e| e.unwrap().file_name().to_string_lossy().into_owned())
                .collect();
            names.sort();
            names
        }
    }

    #[tokio::test]
    async fn network_folder_uses_periodic_compare_without_inotify() {
        let w = World::new().await;
        let sync = Arc::new(w.sync_with(8).with_network_fs(|_| true));
        assert!(sync.is_network());
        let (events_tx, events_rx) = tokio::sync::broadcast::channel(16);
        let stop = tokio_util::sync::CancellationToken::new();
        let timing = crate::watch::Timing {
            quiet: Duration::from_millis(20),
            every: Duration::from_secs(3600),
            without_watch: Duration::from_secs(3600),
            network: Duration::from_millis(100),
            delete_grace: Duration::ZERO,
        };
        let running = {
            let (sync, stop) = (sync.clone(), stop.clone());
            tokio::spawn(async move { sync.run(events_rx, timing, stop).await })
        };
        tokio::time::sleep(Duration::from_millis(60)).await;
        w.write("da-rede.txt", b"no NAS");
        let mut uploaded = false;
        for _ in 0..100 {
            if !w.fake.find_live("da-rede.txt").is_empty() {
                uploaded = true;
                break;
            }
            tokio::time::sleep(Duration::from_millis(20)).await;
        }
        stop.cancel();
        running.await.unwrap();
        drop(events_tx);
        assert!(uploaded, "a comparação periódica da rede subiu o arquivo");
    }

    #[tokio::test]
    async fn first_meeting_links_identical_files() {
        let w = World::new().await;
        w.fake.add_file(&w.folder, "igual.txt", b"mesmo".to_vec());
        w.fake
            .add_file(&w.folder, "da-nuvem.txt", b"nuvem".to_vec());
        w.write("igual.txt", b"mesmo");
        w.write("sub/local.txt", b"local");

        w.reconcile().await;

        w.remote("igual.txt");
        assert_eq!(w.read("da-nuvem.txt"), b"nuvem");
        let up = w.remote("local.txt");
        assert_eq!(w.fake.content(&up), b"local");
        assert_eq!(
            w.fake.meta(&up)["parents"][0],
            w.fake.meta(&w.remote("sub"))["id"]
        );
        let synced: Vec<_> = w
            .store
            .synced_of(w.pair.id)
            .unwrap()
            .into_iter()
            .map(|s| s.rel_path)
            .collect();
        assert_eq!(
            synced,
            ["da-nuvem.txt", "igual.txt", "sub", "sub/local.txt"]
        );
        assert_eq!(
            w.reconcile().await.applied,
            0,
            "a segunda passada não tem nada a fazer"
        );
    }

    #[tokio::test]
    async fn local_edit_goes_up() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.reconcile().await;
        let id = w.remote("a.txt");

        w.write("a.txt", b"dois, maior");
        w.reconcile().await;

        assert_eq!(
            w.remote("a.txt"),
            id,
            "a mesma versão no Drive, com conteúdo novo"
        );
        assert_eq!(w.fake.content(&id), b"dois, maior");
    }

    #[tokio::test]
    async fn remote_edit_comes_down() {
        let w = World::new().await;
        let id = w.fake.add_file(&w.folder, "a.txt", b"um".to_vec());
        w.reconcile().await;

        w.fake.modify_remote(&id, b"da web".to_vec());
        w.reconcile().await;

        assert_eq!(w.read("a.txt"), b"da web");
        assert_eq!(w.local_names(), ["a.txt"], "sem temporário largado");
    }

    #[tokio::test]
    async fn both_edited_keeps_both_versions_everywhere() {
        let w = World::new().await;
        let id = w.fake.add_file(&w.folder, "a.txt", b"um".to_vec());
        w.reconcile().await;

        w.fake.modify_remote(&id, b"da web".to_vec());
        w.write("a.txt", b"do computador");
        w.reconcile().await;

        let names = w.local_names();
        assert_eq!(names.len(), 2, "{names:?}");
        let copy = names.iter().find(|n| n.contains("(conflito ")).unwrap();
        assert!(
            copy.starts_with("a (conflito ") && copy.ends_with(").txt"),
            "{copy}"
        );
        assert_eq!(w.read("a.txt"), b"da web");
        assert_eq!(w.read(copy), b"do computador");
        assert_eq!(w.fake.content(&w.remote(copy)), b"do computador");
        assert_eq!(w.fake.content(&id), b"da web");
        assert_eq!(w.reconcile().await.applied, 0);
    }

    #[tokio::test]
    async fn local_delete_goes_to_drive_trash() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.write("pasta/b.txt", b"dois");
        w.reconcile().await;
        let (a, folder) = (w.remote("a.txt"), w.remote("pasta"));

        std::fs::remove_file(w.local.join("a.txt")).unwrap();
        std::fs::remove_dir_all(w.local.join("pasta")).unwrap();
        w.reconcile().await;

        assert_eq!(w.fake.meta(&a)["trashed"], true);
        assert_eq!(w.fake.meta(&folder)["trashed"], true);
        assert!(w.store.synced_of(w.pair.id).unwrap().is_empty());
    }

    #[tokio::test]
    async fn local_delete_waits_grace_and_recreated_path_updates_same_item() {
        let w = World::new().await;
        w.write("app.js", b"v1");
        w.reconcile().await;
        let id = w.remote("app.js");

        let sync = w.sync_with(8).with_delete_grace(Duration::from_millis(80));
        std::fs::remove_file(w.local.join("app.js")).unwrap();
        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.fake.meta(&id)["trashed"], false);
        assert!(
            w.store
                .synced_of(w.pair.id)
                .unwrap()
                .iter()
                .any(|s| s.rel_path == "app.js"),
            "a base fica à espera da graça"
        );

        w.write("app.js", b"v2, novo");
        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.remote("app.js"), id, "atualiza o mesmo item do Drive");
        assert_eq!(w.fake.content(&id), b"v2, novo");
        assert_eq!(w.fake.meta(&id)["trashed"], false);
        let base = w.store.synced_of(w.pair.id).unwrap();
        let entry = base.iter().find(|s| s.rel_path == "app.js").unwrap();
        assert_eq!(entry.size, b"v2, novo".len() as u64);
        assert_eq!(
            sync.reconcile().await.unwrap().applied,
            0,
            "o hash novo bate com a base e nada sobe de novo"
        );
    }

    #[tokio::test]
    async fn local_delete_goes_to_drive_trash_after_grace() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.reconcile().await;
        let id = w.remote("a.txt");

        let sync = w.sync_with(8).with_delete_grace(Duration::from_millis(50));
        std::fs::remove_file(w.local.join("a.txt")).unwrap();
        sync.reconcile().await.unwrap();
        assert_eq!(w.fake.meta(&id)["trashed"], false);
        tokio::time::sleep(Duration::from_millis(70)).await;
        sync.reconcile().await.unwrap();
        assert_eq!(w.fake.meta(&id)["trashed"], true);
    }

    #[tokio::test]
    async fn grace_timer_trashes_after_deadline_without_other_events() {
        let w = World::new().await;
        w.write("timer.txt", b"um");
        w.reconcile().await;
        let id = w.remote("timer.txt");

        let sync = Arc::new(w.sync_with(8).with_delete_grace(Duration::from_millis(80)));
        let (_tx, rx) = tokio::sync::broadcast::channel(16);
        let stop = tokio_util::sync::CancellationToken::new();
        let timing = crate::watch::Timing {
            quiet: Duration::from_millis(10),
            delete_grace: Duration::from_millis(80),
            ..Default::default()
        };
        let running = tokio::spawn({
            let (sync, stop) = (sync.clone(), stop.clone());
            async move { sync.run(rx, timing, stop).await }
        });
        tokio::time::sleep(Duration::from_millis(40)).await;
        std::fs::remove_file(w.local.join("timer.txt")).unwrap();
        for _ in 0..100 {
            if w.fake.meta(&id)["trashed"] == true {
                stop.cancel();
                running.await.unwrap();
                return;
            }
            tokio::time::sleep(Duration::from_millis(20)).await;
        }
        stop.cancel();
        running.await.unwrap();
        panic!("a exclusão não foi para a lixeira depois da graça");
    }

    #[tokio::test]
    async fn keep_policy_never_trashes_remote_on_local_delete() {
        let mut w = World::new().await;
        w.write("a.txt", b"um");
        w.reconcile().await;
        let id = w.remote("a.txt");

        w.store
            .set_pair_delete_policy(w.pair.id, DeletePolicy::Keep)
            .unwrap();
        w.pair.delete_policy = DeletePolicy::Keep;
        std::fs::remove_file(w.local.join("a.txt")).unwrap();
        let report = w.reconcile().await;
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.fake.meta(&id)["trashed"], false);
        assert_eq!(w.fake.content(&id), b"um");
        assert!(
            w.store
                .synced_of(w.pair.id)
                .unwrap()
                .iter()
                .any(|s| s.rel_path == "a.txt"),
            "a base continua para reconciliar quando o caminho voltar"
        );

        w.write("a.txt", b"dois");
        w.reconcile().await;
        assert_eq!(w.remote("a.txt"), id, "o mesmo item remoto");
        assert_eq!(w.fake.content(&id), b"dois");
        assert_eq!(w.fake.meta(&id)["trashed"], false);
    }

    #[tokio::test]
    async fn paused_pair_does_not_sync_or_trash() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.reconcile().await;
        let id = w.remote("a.txt");

        w.store
            .set_pair_state(w.pair.id, PairState::Stopped(StopReason::Paused))
            .unwrap();
        let mut paused = w.pair.clone();
        paused.state = PairState::Stopped(StopReason::Paused);
        std::fs::remove_file(w.local.join("a.txt")).unwrap();
        let sync = FolderSync::new(
            w.store.clone(),
            client(&w.fake, 8),
            paused,
            Trash::new(w.trash_dir.clone()),
            "conflito".into(),
        )
        .with_delete_grace(Duration::ZERO);
        let report = sync.reconcile().await.unwrap();
        assert_eq!(report.applied, 0);
        assert_eq!(w.fake.meta(&id)["trashed"], false);
    }

    #[tokio::test]
    async fn remote_delete_goes_to_system_trash() {
        let w = World::new().await;
        let id = w.fake.add_file(&w.folder, "a.txt", b"guardado".to_vec());
        w.reconcile().await;

        w.fake.trash_remote(&id);
        w.refresh().await;
        let sync = w.sync_with(8);
        let mut trashed = sync.trashed_changes();
        let report = sync.reconcile().await.unwrap();

        assert!(w.local_names().is_empty());
        assert_eq!(
            std::fs::read(w.trash_dir.join("files/a.txt")).unwrap(),
            b"guardado"
        );
        assert_eq!(report.trashed, 1);
        assert!(trashed.has_changed().unwrap());
        assert_eq!(*trashed.borrow_and_update(), 1, "um aviso por passada");
        assert_eq!(sync.reconcile().await.unwrap().trashed, 0);
        assert!(
            !trashed.has_changed().unwrap(),
            "passada sem lixeira, sem aviso"
        );
        assert!(w.store.synced_of(w.pair.id).unwrap().is_empty());
    }

    /// Com a atividade suspeita (o motor pausou os envios), nada sobe; quando a vigia libera, o
    /// arquivo sobe na comparação seguinte.
    #[tokio::test]
    async fn screened_write_waits_for_the_guard() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        let allowed = Arc::new(std::sync::atomic::AtomicBool::new(false));
        let screened = Arc::new(Mutex::new(vec![]));
        let screen = {
            let (allowed, screened) = (allowed.clone(), screened.clone());
            move |name: &str, path: &Path| {
                screened
                    .lock()
                    .unwrap()
                    .push((name.to_owned(), path.exists()));
                allowed.load(std::sync::atomic::Ordering::SeqCst)
            }
        };
        let sync = w.sync_with(8).with_screen(Arc::new(screen));

        w.refresh().await;
        let report = sync.reconcile().await.unwrap();
        assert!(
            w.fake.find_live("a.txt").is_empty(),
            "a vigia segurou o envio"
        );
        assert_eq!(*screened.lock().unwrap(), [("a.txt".to_owned(), true)]);
        assert!(
            report.failed.is_empty() && sync.failure_count() == 0,
            "envio segurado não vira erro em massa: {report:?}"
        );

        allowed.store(true, std::sync::atomic::Ordering::SeqCst);
        sync.reconcile().await.unwrap();
        assert_eq!(w.fake.find_live("a.txt").len(), 1);
    }

    /// O renomear local de uma pasta sincronizada também passa pela vigia de atividade suspeita,
    /// que no motor olha a extensão nova (é o mesmo gancho de `screen_rename`).
    #[tokio::test]
    async fn local_rename_is_screened_before_it_goes_to_drive() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.reconcile().await;
        let seen = Arc::new(Mutex::new(Vec::new()));
        let screen = {
            let seen = seen.clone();
            move |old: &str, new: &str| seen.lock().unwrap().push((old.to_owned(), new.to_owned()))
        };
        let sync = w.sync_with(8).with_rename_screen(Arc::new(screen));

        std::fs::rename(w.local.join("a.txt"), w.local.join("b.locked")).unwrap();
        sync.reconcile().await.unwrap();

        assert_eq!(
            *seen.lock().unwrap(),
            [("a.txt".to_owned(), "b.locked".to_owned())]
        );
    }

    #[tokio::test]
    async fn local_rename_is_a_move_in_drive() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.write("sub/x", b"");
        w.reconcile().await;
        let id = w.remote("a.txt");

        std::fs::rename(w.local.join("a.txt"), w.local.join("sub/novo.txt")).unwrap();
        w.reconcile().await;

        assert_eq!(w.remote("novo.txt"), id, "o mesmo arquivo, sem novo envio");
        assert_eq!(
            w.fake.meta(&id)["parents"][0],
            w.fake.meta(&w.remote("sub"))["id"]
        );
        assert!(w.fake.find_live("a.txt").is_empty());
        assert_eq!(w.fake.meta(&id)["trashed"], false);
    }

    #[tokio::test]
    async fn remote_move_is_a_rename_here() {
        use std::os::unix::fs::MetadataExt;
        let w = World::new().await;
        let id = w.fake.add_file(&w.folder, "a.txt", b"um".to_vec());
        let sub = w.fake.add_folder(&w.folder, "sub");
        w.reconcile().await;
        let inode = std::fs::metadata(w.local.join("a.txt")).unwrap().ino();

        w.fake.move_remote(&id, &sub);
        w.reconcile().await;

        let moved = std::fs::metadata(w.local.join("sub/a.txt")).unwrap();
        assert_eq!(moved.ino(), inode, "o mesmo arquivo, sem baixar de novo");
        assert_eq!(w.local_names(), ["sub"]);
        assert!(!w.trash_dir.exists(), "nada foi para a lixeira");
    }

    #[tokio::test]
    async fn folder_deleted_on_one_side_keeps_what_is_new_on_the_other() {
        let w = World::new().await;
        w.write("pasta/velho.txt", b"velho");
        w.reconcile().await;
        let folder = w.remote("pasta");

        w.fake.trash_remote(&folder);
        w.write("pasta/novo.txt", b"novo");
        w.reconcile().await;

        assert_eq!(w.fake.content(&w.remote("novo.txt")), b"novo");
        assert_ne!(w.remote("pasta"), folder, "a pasta foi recriada no Drive");
        assert!(
            !w.local.join("pasta/velho.txt").exists(),
            "o que o Drive apagou sai daqui"
        );
        assert_eq!(
            std::fs::read(w.trash_dir.join("files/velho.txt")).unwrap(),
            b"velho"
        );
    }

    /// O caminho que falhou na última comparação fica marcado (emblema de erro) até sincronizar.
    #[test]
    fn folder_failures_never_speak_of_lost_and_found() {
        assert_eq!(
            folder_category(ErrorCategory::NoPermission),
            ErrorCategory::LocalNoPermission
        );
        assert_eq!(
            folder_category(ErrorCategory::LostAndFound),
            ErrorCategory::Unknown
        );
        assert_eq!(folder_category(ErrorCategory::Quota), ErrorCategory::Quota);
    }

    #[tokio::test]
    async fn failed_path_is_remembered_until_it_syncs() {
        let w = World::new().await;
        w.write("x.txt", b"um");
        let sync = w.sync_with(1);
        w.fake
            .inject(gdl_fake_drive::Fault::QuotaExceeded { times: 1000 });
        let changed = sync.failure_changes();

        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.iter().any(|f| f.rel == "x.txt"), "{report:?}");
        assert!(sync.has_failed("x.txt"));
        assert!(!sync.has_failed("outro.txt"));
        assert!(changed.has_changed().unwrap(), "a lista de erros avisou");

        w.fake.clear_faults();
        sync.reconcile().await.unwrap();
        assert!(!sync.has_failed("x.txt"));
        assert!(
            changed.has_changed().unwrap(),
            "a lista de erros esvaziou e avisou"
        );
    }

    #[tokio::test]
    async fn nothing_is_written_through_a_symlinked_folder() {
        let w = World::new().await;
        let sub = w.fake.add_folder(&w.folder, "sub");
        w.fake.add_file(&sub, "x.txt", b"nuvem".to_vec());
        let outside = w._tmp.path().join("fora");
        std::fs::create_dir(&outside).unwrap();
        std::os::unix::fs::symlink(&outside, w.local.join("sub")).unwrap();
        // E um temporário de download plantado como link para fora.
        w.fake.add_file(&w.folder, "y.txt", b"nuvem".to_vec());
        std::os::unix::fs::symlink(outside.join("alvo"), w.local.join(".y.txt.gdl-part")).unwrap();

        w.refresh().await;
        let report = w.sync_with(8).reconcile().await.unwrap();

        assert!(!outside.join("x.txt").exists(), "nada escrito fora do par");
        assert!(
            !outside.join("alvo").exists(),
            "o temporário não segue link"
        );
        assert!(
            report.failed.iter().any(|f| f.rel == "sub/x.txt"),
            "{report:?}"
        );
        assert_eq!(w.read("y.txt"), b"nuvem");
    }

    fn state(w: &World) -> PairState {
        let pairs = w.store.pairs().unwrap();
        pairs.into_iter().find(|p| p.id == w.pair.id).unwrap().state
    }

    #[tokio::test]
    async fn missing_root_stops_the_pair_without_trashing() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.reconcile().await;
        let id = w.remote("a.txt");

        std::fs::rename(&w.local, w._tmp.path().join("Renomeada")).unwrap();
        w.reconcile().await;

        assert_eq!(
            state(&w),
            PairState::Stopped(gdl_store::folders::StopReason::Missing)
        );
        assert_eq!(
            w.fake.meta(&id)["trashed"],
            false,
            "nada foi para a lixeira do Drive"
        );
        assert_eq!(
            w.store.synced_of(w.pair.id).unwrap().len(),
            1,
            "a base fica"
        );

        std::fs::rename(w._tmp.path().join("Renomeada"), &w.local).unwrap();
        w.reconcile().await;
        assert_eq!(state(&w), PairState::Active, "a pasta voltou, o par volta");
    }

    /// Bug da revisão final: um disco desmontado deixa o ponto de montagem vazio, que a
    /// comparação via como "tudo excluído" e mandava para a lixeira do Drive.
    #[tokio::test]
    async fn unmounted_disk_stops_the_pair_without_trashing() {
        static MOUNTED: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(true);
        fn mounted(_: &Path) -> bool {
            MOUNTED.load(Ordering::SeqCst)
        }
        let w = World::new().await;
        let reconcile = || async {
            w.sync_with(2)
                .with_mount_check(mounted)
                .reconcile()
                .await
                .unwrap()
        };
        w.write("a.txt", b"um");
        reconcile().await;
        let id = w.remote("a.txt");

        std::fs::remove_file(w.local.join("a.txt")).unwrap();
        MOUNTED.store(false, Ordering::SeqCst);
        reconcile().await;

        assert_eq!(
            state(&w),
            PairState::Stopped(gdl_store::folders::StopReason::Missing)
        );
        assert_eq!(
            w.fake.meta(&id)["trashed"],
            false,
            "nada foi para a lixeira do Drive"
        );

        w.write("a.txt", b"um");
        MOUNTED.store(true, Ordering::SeqCst);
        reconcile().await;
        assert_eq!(state(&w), PairState::Active, "o disco voltou, o par volta");
    }

    /// Bug da revisão final: sem a pasta (disco fora, pasta apagada), contar os envios pendentes
    /// falhava, e o Espelho não voltava para o Stream.
    #[tokio::test]
    async fn missing_root_has_nothing_pending() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        std::fs::remove_dir_all(&w.local).unwrap();

        assert_eq!(w.sync_with(1).pending_uploads().await.unwrap(), 0);
    }

    /// Bug da revisão final: uma subpasta ilegível fazia a comparação falhar só no log; o par
    /// seguia "ativo" sem sincronizar nada.
    #[tokio::test]
    async fn unreadable_subfolder_stops_the_pair() {
        use std::os::unix::fs::PermissionsExt;
        let w = World::new().await;
        w.write("fechada/a.txt", b"um");
        w.reconcile().await;
        let id = w.remote("a.txt");
        let closed = w.local.join("fechada");
        let mode = |m| std::fs::set_permissions(&closed, std::fs::Permissions::from_mode(m));

        mode(0o000).unwrap();
        let report = w.sync_with(2).reconcile().await;
        mode(0o755).unwrap();

        let report = report.unwrap();
        assert_eq!(
            state(&w),
            PairState::Stopped(gdl_store::folders::StopReason::NoPermission)
        );
        assert!(!report.failed.is_empty());
        assert_eq!(w.fake.meta(&id)["trashed"], false);
        w.reconcile().await;
        assert_eq!(state(&w), PairState::Active, "legível de novo, o par volta");
    }

    #[tokio::test]
    async fn mass_delete_asks_first() {
        let w = World::new().await;
        for n in 0..25 {
            w.write(&format!("f{n}.txt"), b"x");
        }
        w.write("fica.txt", b"y");
        w.reconcile().await;
        for n in 0..25 {
            std::fs::remove_file(w.local.join(format!("f{n}.txt"))).unwrap();
        }
        w.write("novo.txt", b"z");

        w.reconcile().await;
        assert_eq!(state(&w), PairState::ConfirmDeletes(25));
        assert_eq!(
            w.fake.find_live("f0.txt").len(),
            1,
            "nada excluído antes de confirmar"
        );
        w.remote("novo.txt");

        let sync = w.sync_with(8);
        sync.confirm_deletes().unwrap();
        w.refresh().await;
        sync.reconcile().await.unwrap();
        assert!(w.fake.find_live("f0.txt").is_empty());
        assert_eq!(state(&w), PairState::Active);
        w.remote("fica.txt");
    }

    #[tokio::test]
    async fn confirmed_mass_delete_is_not_delayed_again_by_grace() {
        let w = World::new().await;
        for n in 0..25 {
            w.write(&format!("f{n}.txt"), b"x");
        }
        w.reconcile().await;
        let sync = w.sync_with(8).with_delete_grace(Duration::from_millis(50));
        for n in 0..25 {
            std::fs::remove_file(w.local.join(format!("f{n}.txt"))).unwrap();
        }
        sync.reconcile().await.unwrap();
        assert_eq!(w.fake.find_live("f0.txt").len(), 1, "espera a graça");
        tokio::time::sleep(Duration::from_millis(70)).await;
        sync.reconcile().await.unwrap();
        assert_eq!(state(&w), PairState::ConfirmDeletes(25));
        assert_eq!(w.fake.find_live("f0.txt").len(), 1);

        sync.confirm_deletes().unwrap();
        sync.reconcile().await.unwrap();
        assert!(w.fake.find_live("f0.txt").is_empty());
        assert_eq!(state(&w), PairState::Active);
    }

    /// Espera `done` virar verdade (até 10 s).
    async fn eventually(mut done: impl FnMut() -> bool) {
        for _ in 0..200 {
            if done() {
                return;
            }
            tokio::time::sleep(Duration::from_millis(50)).await;
        }
        panic!("não aconteceu a tempo");
    }

    fn quick() -> crate::watch::Timing {
        crate::watch::Timing {
            quiet: Duration::from_millis(300),
            ..Default::default()
        }
    }

    #[tokio::test]
    async fn file_still_being_written_waits_until_stable() {
        use std::io::Write;
        let w = World::new().await;
        let (_events, rx) = tokio::sync::broadcast::channel(16);
        let shutdown = tokio_util::sync::CancellationToken::new();
        let sync = Arc::new(w.sync_with(8));
        let running = tokio::spawn({
            let (sync, shutdown) = (sync.clone(), shutdown.clone());
            async move { sync.run(rx, quick(), shutdown).await }
        });

        let mut file = std::fs::File::create(w.local.join("gravando.txt")).unwrap();
        for _ in 0..10 {
            file.write_all(&[b'x'; 1000]).unwrap();
            tokio::time::sleep(Duration::from_millis(100)).await;
        }
        drop(file);

        eventually(|| w.fake.find_live("gravando.txt").len() == 1).await;
        assert_eq!(w.fake.content(&w.remote("gravando.txt")).len(), 10_000);
        assert_eq!(
            w.fake.requests("/upload/drive/v3/files"),
            1,
            "subiu uma vez, inteiro"
        );
        shutdown.cancel();
        running.await.unwrap();
    }

    #[tokio::test]
    async fn a_change_in_the_drive_is_brought_when_the_engine_says_so() {
        let w = World::new().await;
        let id = w.fake.add_file(&w.folder, "a.txt", b"um".to_vec());
        w.reconcile().await;
        let (events, rx) = tokio::sync::broadcast::channel(16);
        let shutdown = tokio_util::sync::CancellationToken::new();
        let sync = Arc::new(w.sync_with(8));
        let running = tokio::spawn({
            let (sync, shutdown) = (sync.clone(), shutdown.clone());
            async move { sync.run(rx, quick(), shutdown).await }
        });
        tokio::time::sleep(Duration::from_millis(500)).await;

        w.fake.modify_remote(&id, b"da web".to_vec());
        w.refresh().await;
        events
            .send(gdl_engine::events::EngineEvent::ItemsChanged {
                ids: vec![ItemId(id)],
            })
            .unwrap();

        eventually(|| std::fs::read(w.local.join("a.txt")).unwrap() == b"da web").await;
        shutdown.cancel();
        running.await.unwrap();
    }

    #[tokio::test]
    async fn big_file_upload_resumes() {
        let w = World::new().await;
        let data: Vec<u8> = (0..9 * MIB).map(|i| (i % 251) as u8).collect();
        w.write("grande.bin", &data);
        w.refresh().await;
        w.fake
            .inject(Fault::DropConnectionAfterBytes(2 * MIB as u64));

        let report = w.sync_with(1).reconcile().await.unwrap();
        assert_eq!(report.failed.len(), 1, "{report:?}");

        w.reconcile().await;
        assert_eq!(w.fake.content(&w.remote("grande.bin")), data);
        assert_eq!(
            w.fake
                .requests("/upload/drive/v3/files?uploadType=resumable"),
            1,
            "a segunda tentativa continuou a mesma sessão"
        );
    }

    /// Um conflito em modo backup sobe a versão local como arquivo de conflito e deixa a
    /// versão do Drive no caminho original. Uma edição local posterior não pode sobrescrever
    /// esse original (o modo backup nunca traz o Drive e não deve perdê-lo).
    #[tokio::test(flavor = "multi_thread", worker_threads = 4)]
    async fn backup_conflict_does_not_overwrite_the_remote_original() {
        let w = World::upload_only().await;
        let original = w.fake.add_file(&w.folder, "a.txt", b"remoto".to_vec());
        w.write("a.txt", b"local 1");

        w.reconcile().await;
        assert_eq!(w.fake.content(&original), b"remoto");
        assert_eq!(w.read("a.txt"), b"local 1");

        w.write("a.txt", b"local 2");
        w.reconcile().await;

        assert_eq!(
            w.fake.content(&original),
            b"remoto",
            "a edição local não pode sobrescrever o original do Drive"
        );
        assert_eq!(w.read("a.txt"), b"local 2");
    }

    #[tokio::test]
    async fn history_records_uploads_downloads_and_deletions() {
        let w = World::new().await;
        w.write("a.txt", b"um");
        w.reconcile().await;

        let synced = w.store.history(HISTORY_SYNCED, 50).unwrap();
        assert_eq!(synced.len(), 1, "{synced:?}");
        assert_eq!(
            (synced[0].name.as_str(), synced[0].action.as_str()),
            ("a.txt", HISTORY_UPLOADED)
        );
        assert_eq!(synced[0].path, w.local.join("a.txt").display().to_string());

        // Baixar um arquivo criado no Drive.
        w.fake.add_file(&w.folder, "remoto.txt", b"dois".to_vec());
        w.reconcile().await;
        let synced = w.store.history(HISTORY_SYNCED, 50).unwrap();
        assert!(
            synced
                .iter()
                .any(|r| r.name == "remoto.txt" && r.action == HISTORY_DOWNLOADED)
        );

        // Apagar localmente manda a cópia do Drive para a lixeira do Drive.
        std::fs::remove_file(w.local.join("a.txt")).unwrap();
        w.reconcile().await;
        let deleted = w.store.history(HISTORY_DELETED, 50).unwrap();
        assert!(
            deleted
                .iter()
                .any(|r| r.name == "a.txt" && r.action == HISTORY_DRIVE_TRASH)
        );

        // Apagar no Drive manda a cópia local para a lixeira da computadora.
        let remote_id = w.remote("remoto.txt");
        w.fake.trash_remote(&remote_id);
        w.reconcile().await;
        let deleted = w.store.history(HISTORY_DELETED, 50).unwrap();
        assert!(
            deleted
                .iter()
                .any(|r| r.name == "remoto.txt" && r.action == HISTORY_COMPUTER_TRASH)
        );
    }

    #[tokio::test]
    async fn excluded_folder_is_skipped_and_trashed_on_drive_if_already_synced() {
        let w = World::new().await;
        w.write("manter/ok.txt", b"ok");
        w.write("excluir/segredo.txt", b"segredo");
        w.reconcile().await;

        assert_eq!(w.fake.find_live("ok.txt").len(), 1);
        assert_eq!(w.fake.find_live("excluir").len(), 1);
        assert_eq!(w.fake.find_live("segredo.txt").len(), 1);

        let sync = w
            .sync_with(8)
            .with_excluded_folders(vec![w.local.join("excluir")]);
        w.refresh().await;
        sync.reconcile().await.unwrap();

        assert_eq!(w.fake.find_live("ok.txt").len(), 1, "o resto permanece");
        assert!(
            w.fake.find_live("excluir").is_empty(),
            "a pasta excluída foi removida do Drive"
        );
        assert!(
            w.local.join("excluir/segredo.txt").exists(),
            "continua intacta no computador"
        );
        // O que aparece depois na pasta excluída não sobe.
        w.write("excluir/novo.txt", b"novo");
        w.refresh().await;
        sync.reconcile().await.unwrap();
        assert!(w.fake.find_live("novo.txt").is_empty());
        assert!(w.local.join("excluir/novo.txt").exists());
    }

    #[tokio::test]
    async fn excluded_folder_skips_mass_delete_confirmation() {
        let w = World::new().await;
        for i in 0..30 {
            w.write(&format!("excluir/f{i}.txt"), b"x");
        }
        w.reconcile().await;
        assert_eq!(w.fake.find_live("f0.txt").len(), 1);

        let sync = w
            .sync_with(8)
            .with_excluded_folders(vec![w.local.join("excluir")]);
        w.refresh().await;
        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(sync.state().unwrap(), gdl_store::folders::PairState::Active);
        assert!(w.fake.find_live("excluir").is_empty());
        assert!(w.local.join("excluir/f0.txt").exists());
    }

    #[tokio::test]
    async fn ignore_rules_skip_both_sides_without_deleting_anything() {
        let w = World::new().await;
        let cache = w.fake.add_folder(&w.folder, "cache");
        w.fake
            .add_file(&cache, "data.bin", b"remoto-cache".to_vec());
        w.fake
            .add_file(&w.folder, "remoto.tmp", b"nao-baixar".to_vec());
        w.fake.add_file(&w.folder, "manter.txt", b"baixar".to_vec());
        w.write("manter-local.txt", b"subir");
        w.write("nota.tmp", b"nao-subir");
        w.write("guardar.tmp", b"subir-mesmo-assim");
        w.write("build/out.o", b"artefato");
        w.write("logs/antigo/a.log", b"log");

        let patterns = ["*.tmp", "build/", "cache/", "logs/", "!guardar.tmp"]
            .into_iter()
            .map(str::to_owned)
            .collect();
        let sync = w.sync_with(8).with_ignore_rules(patterns);
        w.refresh().await;
        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);

        assert!(w.fake.find_live("nota.tmp").is_empty());
        assert!(w.fake.find_live("out.o").is_empty());
        assert!(w.fake.find_live("a.log").is_empty());
        assert_eq!(w.fake.find_live("guardar.tmp").len(), 1);
        assert_eq!(
            w.local_names(),
            vec![
                "build".to_string(),
                "guardar.tmp".to_string(),
                "logs".to_string(),
                "manter-local.txt".to_string(),
                "manter.txt".to_string(),
                "nota.tmp".to_string(),
            ]
        );
        // O que foi ignorado continua no computador e no Drive, sem cópia do outro lado.
        assert_eq!(w.read("build/out.o"), b"artefato");
        assert!(w.local.join("logs/antigo/a.log").exists());
        assert_eq!(w.read("manter.txt"), b"baixar");
        assert!(!w.local.join("remoto.tmp").exists());
        assert!(!w.local.join("cache/data.bin").exists());
        assert_eq!(w.fake.find_live("cache").len(), 1);
        assert_eq!(w.fake.find_live("data.bin").len(), 1);
    }

    #[tokio::test]
    async fn adding_an_ignore_rule_keeps_what_was_synced_and_removing_it_resumes() {
        let w = World::new().await;
        w.write("viejo.tmp", b"versao 1");
        w.reconcile().await;
        let id = w.remote("viejo.tmp");
        assert_eq!(w.fake.content(&id), b"versao 1");

        // A regra chega depois: o arquivo que já estava dos dois lados não some nem muda.
        w.write("viejo.tmp", b"versao 2 local");
        let ignored = w.sync_with(8).with_ignore_rules(vec!["*.tmp".into()]);
        w.refresh().await;
        let report = ignored.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.fake.content(&id), b"versao 1", "não sobe ignorado");
        assert_eq!(w.read("viejo.tmp"), b"versao 2 local");
        assert_eq!(
            w.store.synced_of(w.pair.id).unwrap().len(),
            1,
            "a base continua guardada para quando a regra sair"
        );
        assert_eq!(w.fake.find_live("viejo.tmp"), vec![id.clone()]);

        // Sem a regra, a edição local guardada segue para o Drive.
        w.refresh().await;
        let report = w.sync_with(8).reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.fake.content(&id), b"versao 2 local");
    }

    #[tokio::test]
    async fn ignore_rules_also_keep_mirror_files_remote() {
        let w = World::mirror().await;
        let root = w.fake.root_id();
        let cache = w.fake.add_folder(&root, "cache");
        w.fake.add_file(&cache, "data.bin", b"cache".to_vec());
        w.fake.add_file(&root, "manter.txt", b"ok".to_vec());
        w.fake.add_folder(&root, "node_modules");

        let sync = w
            .sync_with(8)
            .with_ignore_rules(vec!["cache/".into(), "node_modules/".into()]);
        w.refresh().await;
        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.read("manter.txt"), b"ok");
        assert!(!w.local.join("cache").exists());
        assert!(!w.local.join("node_modules").exists());
        assert_eq!(w.fake.find_live("data.bin").len(), 1);
    }

    #[tokio::test]
    async fn download_only_follows_drive_without_uploading_or_losing_local_work() {
        let w = World::download_only().await;
        let remoto = w.fake.add_file(&w.folder, "remoto.txt", b"v1".to_vec());
        let apagar = w.fake.add_file(&w.folder, "apagar.txt", b"some".to_vec());
        w.reconcile().await;
        assert_eq!(w.read("remoto.txt"), b"v1");
        assert_eq!(w.read("apagar.txt"), b"some");

        // O que muda no Drive desce.
        w.fake.modify_remote(&remoto, b"v2".to_vec());
        w.reconcile().await;
        assert_eq!(w.read("remoto.txt"), b"v2");

        // Edição local não sobe: vira cópia de conflito ao lado e a versão do Drive volta.
        w.write("remoto.txt", b"editado aqui");
        w.reconcile().await;
        assert_eq!(w.read("remoto.txt"), b"v2");
        let names = w.local_names();
        assert_eq!(names.len(), 3, "{names:?}");
        let copia = names
            .iter()
            .find(|n| *n != "remoto.txt" && *n != "apagar.txt")
            .unwrap()
            .clone();
        assert_eq!(w.read(&copia), b"editado aqui");
        assert_eq!(w.fake.content(&remoto), b"v2");
        assert!(
            w.fake.find_live(&copia).is_empty(),
            "a cópia local não pode subir"
        );
        w.reconcile().await;
        assert_eq!(w.local_names().len(), 3, "a cópia não se multiplica");

        // Excluir no computador traz de volta.
        std::fs::remove_file(w.local.join("remoto.txt")).unwrap();
        w.reconcile().await;
        assert_eq!(w.read("remoto.txt"), b"v2");

        // Arquivo novo só no computador fica local, sem subir.
        w.write("so-local.txt", b"meu");
        w.reconcile().await;
        assert_eq!(w.read("so-local.txt"), b"meu");
        assert!(w.fake.find_live("so-local.txt").is_empty());

        // Editado aqui e apagado no Drive: a edição fica no computador, sem subir.
        w.write("remoto.txt", b"edicao antes de apagar");
        w.fake.trash_remote(&remoto);
        w.reconcile().await;
        assert_eq!(w.read("remoto.txt"), b"edicao antes de apagar");
        assert!(w.fake.find_live("remoto.txt").is_empty());

        // Apagado no Drive sem edição local vai para a lixeira do sistema.
        w.fake.trash_remote(&apagar);
        w.reconcile().await;
        assert!(!w.local.join("apagar.txt").exists());
        assert_eq!(
            std::fs::read(w.trash_dir.join("files/apagar.txt")).unwrap(),
            b"some"
        );
    }

    struct FixedPeer {
        bytes: Vec<u8>,
        md5: String,
    }

    #[async_trait::async_trait]
    impl PeerSource for FixedPeer {
        async fn read_range(
            &self,
            _id: &str,
            md5: &str,
            size: u64,
            start: u64,
            end: u64,
        ) -> Option<Vec<u8>> {
            if md5 != self.md5 || size != self.bytes.len() as u64 || end > size || start >= end {
                return None;
            }
            Some(self.bytes[start as usize..end as usize].to_vec())
        }
    }

    #[tokio::test]
    async fn folder_download_prefers_peer_then_falls_back_on_bad_checksum() {
        let w = World::new().await;
        let bytes = b"conteudo remoto pela rede local".to_vec();
        let id = w.fake.add_file(&w.folder, "da-rede.txt", bytes.clone());
        w.refresh().await;
        let item = w.store.get(&ItemId(id.clone())).unwrap().unwrap();
        let md5 = item.md5.clone().unwrap();
        let peer = Arc::new(FixedPeer {
            bytes: bytes.clone(),
            md5,
        });
        let provider = {
            let peer = peer.clone();
            move || Some(peer.clone() as Arc<dyn PeerSource>)
        };
        let sync = w.sync_with(8).with_peer_source(Arc::new(provider));
        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.read("da-rede.txt"), bytes);
        assert_eq!(w.fake.downloaded_bytes(), 0, "não pediu conteúdo ao Drive");

        // Conteúdo do vizinho com MD5 errado: cai para o Drive e grava o certo.
        let w = World::new().await;
        let bytes = b"conteudo certo do Drive".to_vec();
        let id = w.fake.add_file(&w.folder, "do-drive.txt", bytes.clone());
        w.refresh().await;
        let item = w.store.get(&ItemId(id)).unwrap().unwrap();
        let bad = Arc::new(FixedPeer {
            bytes: b"conteudo errado".to_vec(),
            md5: item.md5.clone().unwrap(),
        });
        let provider = {
            let bad = bad.clone();
            move || Some(bad.clone() as Arc<dyn PeerSource>)
        };
        let sync = w.sync_with(8).with_peer_source(Arc::new(provider));
        let report = sync.reconcile().await.unwrap();
        assert!(report.failed.is_empty(), "{:?}", report.failed);
        assert_eq!(w.read("do-drive.txt"), bytes);
        assert!(w.fake.downloaded_bytes() >= bytes.len() as u64);
    }

    #[tokio::test]
    async fn mirror_writes_pointers_and_links_and_leaves_computers_out() {
        let w = World::mirror().await;
        let root = w.fake.root_id();
        let doc = w
            .fake
            .add_gdoc(&root, "Plano", "application/vnd.google-apps.document");
        let target = w.fake.add_file(&root, "alvo.txt", b"alvo".to_vec());
        w.fake.add_shortcut(&root, "atalho", &target);
        let support = w.fake.add_folder(&root, "Computadores");
        w.fake.add_file(&support, "backup.txt", b"b".to_vec());
        w.refresh().await;
        w.store.set_computers_folder(&ItemId(support)).unwrap();

        w.reconcile().await;

        assert_eq!(
            w.local_names(),
            ["Pasta", "Plano.gdoc", "alvo.txt", "atalho"]
        );
        let pointer = w.read("Plano.gdoc");
        assert_eq!(
            gdl_engine::gdocs::pointer_doc_id(&pointer).as_deref(),
            Some(doc.as_str())
        );
        assert_eq!(
            std::fs::read_link(w.local.join("atalho")).unwrap(),
            PathBuf::from(format!(
                "/montagem/.shortcut-targets-by-id/{target}/alvo.txt"
            ))
        );
        assert_eq!(w.reconcile().await.applied, 0, "nada a refazer");
        assert!(
            w.fake.find_live("Plano.gdoc").is_empty(),
            "o ponteiro não sobe"
        );

        w.fake.trash_remote(&doc);
        w.reconcile().await;
        assert!(!w.local.join("Plano.gdoc").exists());
        assert!(
            w.trash_dir.join("files/Plano.gdoc").exists(),
            "vai para a lixeira"
        );
        assert!(w.fake.find_live("Plano.gdoc").is_empty());
    }

    /// Bug da revisão final: um arquivo de verdade no lugar de um atalho ou ponteiro já gravado
    /// era truncado ou apagado de vez ao regravar o link.
    #[tokio::test(flavor = "multi_thread", worker_threads = 4)]
    async fn user_file_over_a_link_goes_to_the_trash_before_rewriting() {
        let w = World::mirror().await;
        let root = w.fake.root_id();
        w.fake
            .add_gdoc(&root, "Plano", "application/vnd.google-apps.document");
        let target = w.fake.add_file(&root, "alvo.txt", b"alvo".to_vec());
        w.fake.add_shortcut(&root, "atalho", &target);
        w.refresh().await;
        w.reconcile().await;

        std::fs::remove_file(w.local.join("atalho")).unwrap();
        std::fs::write(w.local.join("atalho"), b"copia de verdade").unwrap();
        std::fs::write(w.local.join("Plano.gdoc"), b"meu texto").unwrap();
        w.reconcile().await;

        assert!(
            std::fs::symlink_metadata(w.local.join("atalho"))
                .unwrap()
                .is_symlink()
        );
        assert_eq!(
            std::fs::read(w.trash_dir.join("files/atalho")).unwrap(),
            b"copia de verdade"
        );
        assert_eq!(
            std::fs::read(w.trash_dir.join("files/Plano.gdoc")).unwrap(),
            b"meu texto"
        );
    }

    #[tokio::test]
    async fn folder_downloads_google_docs_as_office_and_uploads_edits_back() {
        let w = World::new().await;
        let doc = w.fake.add_gdoc_with_content(
            &w.folder,
            "Plano",
            "application/vnd.google-apps.document",
            b"versao 1".to_vec(),
        );
        let sheet = w.fake.add_gdoc_with_content(
            &w.folder,
            "Planilha",
            "application/vnd.google-apps.spreadsheet",
            b"celulas".to_vec(),
        );
        let slides = w.fake.add_gdoc_with_content(
            &w.folder,
            "Apresentacao",
            "application/vnd.google-apps.presentation",
            b"slides".to_vec(),
        );
        let form = w
            .fake
            .add_gdoc(&w.folder, "Formulario", "application/vnd.google-apps.form");

        w.reconcile_plain_as(Conversion::Office).await;

        assert_eq!(w.read("Plano.docx"), b"versao 1");
        assert_eq!(w.read("Planilha.xlsx"), b"celulas");
        assert_eq!(w.read("Apresentacao.pptx"), b"slides");
        assert!(!w.local.join("Plano.gdoc").exists());
        assert!(!w.local.join("Formulario.gform").exists());
        let synced = w.store.synced_of(w.pair.id).unwrap();
        let base = synced
            .iter()
            .find(|s| s.rel_path == "Plano.docx")
            .expect("base do documento convertido");
        assert_eq!(base.item_id, ItemId(doc.clone()));
        let expected_md5 = gdl_common::hex(&Md5::digest(b"versao 1"));
        assert_eq!(base.md5.as_deref(), Some(expected_md5.as_str()));
        assert!(base.remote_md5.is_some(), "revisão nativa separada");

        // Uma segunda comparação sem mudanças não baixa nem envia nada.
        let exports = w.fake.requests("/drive/v3/files/");
        let uploads = w.fake.requests("/upload/drive/v3/files");
        assert_eq!(w.reconcile_plain_as(Conversion::Office).await.applied, 0);
        assert_eq!(w.fake.requests("/drive/v3/files/"), exports);
        assert_eq!(w.fake.requests("/upload/drive/v3/files"), uploads);

        // Edição local: sobe convertida para o mesmo Documento Google, sem criar binário.
        w.write("Plano.docx", b"editado");
        w.reconcile_plain_as(Conversion::Office).await;
        assert_eq!(w.fake.content(&doc), b"editado");
        assert_eq!(w.fake.content(&sheet), b"celulas");
        assert!(w.fake.find_live("Plano.docx").is_empty());
        assert_eq!(w.read("Plano.docx"), b"editado");
        let exports = w.fake.requests("/drive/v3/files/");
        let uploads = w.fake.requests("/upload/drive/v3/files");
        w.reconcile_plain_as(Conversion::Office).await;
        assert_eq!(w.fake.requests("/drive/v3/files/"), exports);
        assert_eq!(w.fake.requests("/upload/drive/v3/files"), uploads);

        // Edição no Drive: desce a exportação nova e não reenvia.
        w.fake.modify_remote(&doc, b"da nuvem".to_vec());
        w.reconcile_plain_as(Conversion::Office).await;
        assert_eq!(w.read("Plano.docx"), b"da nuvem");
        assert_eq!(w.fake.requests("/upload/drive/v3/files"), uploads);

        // Os três tipos continuam sendo os mesmos itens do Drive (o formulário nem aparece).
        assert_eq!(w.fake.content(&doc), b"da nuvem");
        assert_eq!(w.fake.content(&slides), b"slides");
        assert_eq!(w.fake.meta(&form)["name"], "Formulario");
    }

    #[tokio::test]
    async fn mirror_converts_google_docs_and_removes_stale_pointers() {
        let w = World::mirror().await;
        let root = w.fake.root_id();
        let doc = w.fake.add_gdoc_with_content(
            &root,
            "Plano",
            "application/vnd.google-apps.document",
            b"versao 1".to_vec(),
        );
        w.fake
            .add_gdoc(&root, "Formulario", "application/vnd.google-apps.form");

        // Desligada: ponteiro, como sempre foi.
        w.reconcile().await;
        assert!(w.local.join("Plano.gdoc").exists());
        assert!(w.local.join("Formulario.gform").exists());

        // Ligada: o ponteiro antigo vai para a lixeira, o conteúdo editável desce.
        w.reconcile_as(Conversion::Office).await;
        assert!(!w.local.join("Plano.gdoc").exists());
        assert_eq!(w.read("Plano.docx"), b"versao 1");
        assert!(w.local.join("Formulario.gform").exists(), "não convertível");

        w.write("Plano.docx", b"editado no espelho");
        w.reconcile_as(Conversion::Office).await;
        assert_eq!(w.fake.content(&doc), b"editado no espelho");
        assert_eq!(
            w.fake.find_live("Plano.docx"),
            Vec::<String>::new(),
            "não cria binário"
        );

        // Desligar de novo restaura o ponteiro e limpa a cópia limpa para a lixeira.
        w.reconcile_as(Conversion::Off).await;
        assert!(w.local.join("Plano.gdoc").exists());
        assert!(!w.local.join("Plano.docx").exists());
        assert!(w.trash_dir.join("files/Plano.docx").exists());
        assert_eq!(w.fake.content(&doc), b"editado no espelho");
        assert!(w.local.join("Formulario.gform").exists());
    }

    #[tokio::test]
    async fn switching_conversion_format_keeps_local_edits_as_binary_copies() {
        let w = World::new().await;
        let clean = w.fake.add_gdoc_with_content(
            &w.folder,
            "Limpo",
            "application/vnd.google-apps.document",
            b"versao 1".to_vec(),
        );
        let edited = w.fake.add_gdoc_with_content(
            &w.folder,
            "Editado",
            "application/vnd.google-apps.document",
            b"original".to_vec(),
        );

        w.reconcile_plain_as(Conversion::Office).await;
        w.write("Editado.docx", b"minha edicao");
        let report = w.reconcile_plain_as(Conversion::OpenDocument).await;
        // A limpeza das cópias antigas não pede confirmação de exclusão em massa.
        assert!(report.failed.is_empty());
        assert_eq!(w.read("Limpo.odt"), b"versao 1");
        assert_eq!(w.read("Editado.odt"), b"original");
        assert!(!w.local.join("Limpo.docx").exists());
        assert!(w.trash_dir.join("files/Limpo.docx").exists());
        // A edição local continua no computador e sobe como arquivo binário próprio.
        assert_eq!(w.read("Editado.docx"), b"minha edicao");
        assert_eq!(w.fake.content(&clean), b"versao 1");
        assert_eq!(w.fake.content(&edited), b"original");
        let copy = w.remote("Editado.docx");
        assert_eq!(w.fake.content(&copy), b"minha edicao");

        // Um segundo passe não repete nada.
        assert_eq!(
            w.reconcile_plain_as(Conversion::OpenDocument).await.applied,
            0
        );
    }

    #[tokio::test]
    async fn renaming_converted_docs_on_either_side_keeps_the_synced_revision() {
        let w = World::new().await;
        let doc = w.fake.add_gdoc_with_content(
            &w.folder,
            "Plano",
            "application/vnd.google-apps.document",
            b"conteudo".to_vec(),
        );
        w.reconcile_plain_as(Conversion::Office).await;
        assert_eq!(w.read("Plano.docx"), b"conteudo");

        // Renomear no computador renomeia o Documento Google sem reexportar nem criar outro.
        std::fs::rename(w.local.join("Plano.docx"), w.local.join("Outro.docx")).unwrap();
        w.reconcile_plain_as(Conversion::Office).await;
        assert_eq!(w.fake.meta(&doc)["name"], "Outro");
        assert_eq!(w.read("Outro.docx"), b"conteudo");
        assert_eq!(w.fake.find_live("Outro.docx").len(), 0, "não cria binário");
        let exports = w.fake.requests("/drive/v3/files/");
        let report = w.reconcile_plain_as(Conversion::Office).await;
        assert_eq!(report.applied, 0, "{report:?}");
        assert_eq!(
            w.fake.requests("/drive/v3/files/"),
            exports,
            "a revisão nova do renomear já é a base"
        );

        // Renomear no Drive leva o arquivo local junto, também sem baixar de novo.
        client(&w.fake, 8)
            .rename_move(&doc, Some("Final"), None, None)
            .await
            .unwrap();
        w.reconcile_plain_as(Conversion::Office).await;
        assert!(!w.local.join("Outro.docx").exists());
        assert_eq!(w.read("Final.docx"), b"conteudo");
        let exports = w.fake.requests("/drive/v3/files/");
        let report = w.reconcile_plain_as(Conversion::Office).await;
        assert_eq!(report.applied, 0, "{report:?}");
        assert_eq!(
            w.fake.requests("/drive/v3/files/"),
            exports,
            "a revisão do renomear remoto já é a base"
        );
    }

    #[tokio::test]
    async fn converted_names_do_not_overwrite_remote_files_with_the_same_name() {
        let w = World::new().await;
        w.fake.add_gdoc_with_content(
            &w.folder,
            "Plano",
            "application/vnd.google-apps.document",
            b"documento".to_vec(),
        );
        w.fake
            .add_file(&w.folder, "Plano.docx", b"binario".to_vec());

        w.reconcile_plain_as(Conversion::Office).await;

        assert_eq!(w.read("Plano.docx"), b"binario");
        assert_eq!(w.read("Plano (1).docx"), b"documento");
    }

    #[tokio::test]
    async fn converted_google_doc_conflict_preserves_local_edit_in_drive() {
        let w = World::new().await;
        let doc = w.fake.add_gdoc_with_content(
            &w.folder,
            "Plano",
            "application/vnd.google-apps.document",
            b"versao 1".to_vec(),
        );
        w.reconcile_plain_as(Conversion::Office).await;
        w.write("Plano.docx", b"edicao local");
        w.fake.modify_remote(&doc, b"edicao remota".to_vec());

        w.reconcile_plain_as(Conversion::Office).await;

        // A edição local ficou numa cópia com o sufixo de conflito e subiu como binário; o
        // documento Google ficou com a versão remota e foi baixado de novo no caminho original.
        assert_eq!(w.fake.content(&doc), b"edicao remota");
        assert_eq!(w.read("Plano.docx"), b"edicao remota");
        let conflict = w
            .local_names()
            .into_iter()
            .find(|n| n.starts_with("Plano (conflito") && n.ends_with(".docx"))
            .expect("cópia de conflito local");
        assert_eq!(w.read(&conflict), b"edicao local");
        let created = w.remote(&conflict);
        assert_eq!(w.fake.content(&created), b"edicao local");
        assert_eq!(
            w.fake.meta(&created)["mimeType"],
            "application/octet-stream",
            "cópia de conflito é binária, não outro Documento Google"
        );
    }
}
