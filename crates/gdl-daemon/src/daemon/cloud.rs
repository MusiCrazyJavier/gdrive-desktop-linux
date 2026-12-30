//! O navegador de nuvem: lista pastas, arquivos e Documentos Google direto do banco da conta,
//! sem depender da montagem, e cria/apaga/abre itens pelo Drive.

use gdl_drive::client::{FOLDER_MIME, SHORTCUT_MIME};
use gdl_engine::EngineError;
use gdl_engine::engine::Engine;
use gdl_engine::gdocs::web_url;
use gdl_ipc::{CloudCrumb, CloudEntry, CloudListing, CloudRoot, ServiceError};
use gdl_store::{Inode, Item, ItemId, ItemKind};

use super::{Daemon, engine_error, failed};

/// ID sintético da raiz "Compartilhados comigo".
const SHARED_ROOT: &str = "__shared";

fn entry_from_item(item: &Item) -> CloudEntry {
    let (mime, is_dir) = match &item.kind {
        ItemKind::Folder => (FOLDER_MIME.to_string(), true),
        ItemKind::GoogleDoc { mime } => (mime.clone(), false),
        ItemKind::Shortcut { .. } => (SHORTCUT_MIME.to_string(), false),
        ItemKind::File => (String::new(), false),
    };
    let size = match item.kind {
        ItemKind::File => item.size,
        _ => 0,
    };
    CloudEntry {
        id: item.id.0.clone(),
        name: item.remote_name.clone(),
        mime,
        is_dir,
        size,
        modified_ms: item.modified_ms,
        can_edit: item.can_edit,
        owned_by_me: item.owned_by_me,
        owner: String::new(),
        origin: String::new(),
    }
}

fn sort_entries(entries: &mut [CloudEntry]) {
    entries.sort_by(|a, b| {
        b.is_dir
            .cmp(&a.is_dir)
            .then_with(|| a.name.to_lowercase().cmp(&b.name.to_lowercase()))
    });
}

impl Daemon {
    pub async fn cloud_roots(&self, account: &str) -> Result<Vec<CloudRoot>, ServiceError> {
        let engine = self.account_engine(account).await?;
        let store = engine.store();
        let my_root = store
            .by_inode(Inode::ROOT)
            .map_err(failed)?
            .filter(|i| !i.trashed)
            .ok_or_else(|| ServiceError::NotFound("root".into()))?;
        let shared_name = self.i18n.tr("cloud-shared-root", &[]);
        let mut roots = vec![
            CloudRoot {
                id: my_root.id.0.clone(),
                name: self.layout.my_drive.clone(),
                kind: "my-drive".into(),
                can_create: my_root.can_edit,
            },
            CloudRoot {
                id: SHARED_ROOT.into(),
                name: shared_name,
                kind: "shared-with-me".into(),
                can_create: false,
            },
        ];
        for drive in store.shared_drives().map_err(failed)? {
            if !drive.enabled {
                continue;
            }
            let Some(root) = store.get(&drive.id).map_err(failed)?.filter(|i| !i.trashed) else {
                continue;
            };
            roots.push(CloudRoot {
                id: drive.id.0,
                name: drive.name,
                kind: "shared-drive".into(),
                can_create: root.can_edit,
            });
        }
        Ok(roots)
    }

    pub async fn cloud_list(
        &self,
        account: &str,
        folder_id: &str,
    ) -> Result<CloudListing, ServiceError> {
        let engine = self.account_engine(account).await?;
        let store = engine.store();
        if folder_id == SHARED_ROOT {
            let root = CloudRoot {
                id: SHARED_ROOT.into(),
                name: self.i18n.tr("cloud-shared-root", &[]),
                kind: "shared-with-me".into(),
                can_create: false,
            };
            let shared = engine.shared_with_me().await.map_err(failed)?;
            let mut entries: Vec<CloudEntry> = shared
                .into_iter()
                .map(|s| CloudEntry {
                    mime: s.file.mime_type.clone(),
                    is_dir: s.file.mime_type == FOLDER_MIME,
                    size: s.file.size.unwrap_or(0),
                    modified_ms: s.file.modified_ms,
                    can_edit: s.file.can_edit,
                    owned_by_me: false,
                    owner: s.owner,
                    origin: "shared".into(),
                    id: s.file.id,
                    name: s.file.name,
                })
                .collect();
            sort_entries(&mut entries);
            return Ok(CloudListing {
                crumbs: vec![CloudCrumb {
                    id: root.id.clone(),
                    name: root.name.clone(),
                }],
                root,
                entries,
                can_create: false,
            });
        }
        let root_id = store.by_inode(Inode::ROOT).map_err(failed)?.map(|i| i.id);
        let id = match folder_id.is_empty() {
            true => root_id
                .clone()
                .ok_or_else(|| ServiceError::NotFound("root".into()))?,
            false => ItemId(folder_id.to_string()),
        };
        let item = store
            .get(&id)
            .map_err(failed)?
            .filter(|i| !i.trashed)
            .ok_or_else(|| ServiceError::NotFound(folder_id.to_string()))?;
        if item.kind != ItemKind::Folder {
            return Err(ServiceError::InvalidArgs("folder".into()));
        }
        let mut entries: Vec<CloudEntry> = store
            .children(&item.id)
            .map_err(failed)?
            .iter()
            .map(entry_from_item)
            .collect();
        sort_entries(&mut entries);

        let mut chain = vec![item.clone()];
        let mut current = item.clone();
        for _ in 0..256 {
            let Some(parent_id) = current.parent.clone() else {
                break;
            };
            let Some(parent) = store
                .get(&parent_id)
                .map_err(failed)?
                .filter(|p| !p.trashed)
            else {
                break;
            };
            chain.push(parent.clone());
            current = parent;
        }
        chain.reverse();
        let top = chain.first().expect("o próprio item");
        let is_my_root = Some(&top.id) == root_id.as_ref() || top.inode == Inode::ROOT;
        let root_name = match is_my_root {
            true => self.layout.my_drive.clone(),
            false => top.remote_name.clone(),
        };
        let root = CloudRoot {
            id: top.id.0.clone(),
            name: root_name.clone(),
            kind: if is_my_root {
                "my-drive".into()
            } else {
                "shared-drive".into()
            },
            can_create: top.can_edit,
        };
        let crumbs = chain
            .iter()
            .enumerate()
            .map(|(i, it)| CloudCrumb {
                id: it.id.0.clone(),
                name: match i == 0 {
                    true => root_name.clone(),
                    false => it.remote_name.clone(),
                },
            })
            .collect();
        let can_create = item.can_edit;
        Ok(CloudListing {
            root,
            crumbs,
            entries,
            can_create,
        })
    }

    /// Consulta as mudanças do Drive antes de listar a pasta: renomear ou criar na web aparece
    /// sem esperar a próxima consulta periódica.
    pub async fn cloud_refresh(
        &self,
        account: &str,
        folder_id: &str,
    ) -> Result<CloudListing, ServiceError> {
        let engine = self.account_engine(account).await?;
        engine.refresh().await;
        self.cloud_list(account, folder_id).await
    }

    /// Os itens pedidos que ainda estão no banco local, para atualizar nomes dos recentes.
    pub async fn cloud_entries(
        &self,
        account: &str,
        ids: &[String],
    ) -> Result<Vec<CloudEntry>, ServiceError> {
        const MAX_IDS: usize = 64;
        let engine = self.account_engine(account).await?;
        let store = engine.store();
        let mut entries = Vec::new();
        for id in ids.iter().take(MAX_IDS) {
            let Some(item) = store.get(&ItemId(id.clone())).map_err(failed)? else {
                continue;
            };
            if !item.trashed {
                entries.push(entry_from_item(&item));
            }
        }
        Ok(entries)
    }

    pub async fn cloud_create(
        &self,
        account: &str,
        parent_id: &str,
        kind: &str,
    ) -> Result<CloudEntry, ServiceError> {
        let engine = self.account_engine(account).await?;
        let store = engine.store();
        let parent_id = match parent_id.is_empty() {
            true => store
                .by_inode(Inode::ROOT)
                .map_err(failed)?
                .map(|i| i.id)
                .ok_or_else(|| ServiceError::NotFound("root".into()))?,
            false => ItemId(parent_id.to_string()),
        };
        let parent = store
            .get(&parent_id)
            .map_err(failed)?
            .filter(|i| !i.trashed)
            .ok_or_else(|| ServiceError::NotFound(parent_id.0.clone()))?;
        if parent.kind != ItemKind::Folder {
            return Err(ServiceError::InvalidArgs("parent_id".into()));
        }
        if !parent.can_edit {
            return Err(ServiceError::Refused("cloud-read-only".into()));
        }
        let item = match kind {
            "folder" => {
                let name = self.i18n.tr("cloud-new-folder-name", &[]);
                engine
                    .create_folder(&parent.id, &name)
                    .await
                    .map_err(failed)?
            }
            "document" | "spreadsheet" | "presentation" => {
                let (mime, name_key) = match kind {
                    "document" => ("application/vnd.google-apps.document", "new-document-name"),
                    "spreadsheet" => (
                        "application/vnd.google-apps.spreadsheet",
                        "new-spreadsheet-name",
                    ),
                    _ => (
                        "application/vnd.google-apps.presentation",
                        "new-presentation-name",
                    ),
                };
                let name = self.i18n.tr(name_key, &[]);
                engine
                    .create_google_file(&parent.id, &name, mime)
                    .await
                    .map_err(failed)?
            }
            _ => return Err(ServiceError::InvalidArgs("kind".into())),
        };
        Ok(entry_from_item(&item))
    }

    pub async fn cloud_trash(&self, account: &str, item_id: &str) -> Result<(), ServiceError> {
        let engine = self.account_engine(account).await?;
        engine
            .trash_from_storage(&ItemId(item_id.to_string()))
            .await
            .map_err(|e| engine_error(e, item_id))
    }

    async fn cloud_link_for(&self, engine: &Engine, item_id: &str) -> Result<String, ServiceError> {
        if let Some(item) = engine
            .store()
            .get(&ItemId(item_id.to_string()))
            .map_err(failed)?
            && !item.trashed
            && let Some(url) = web_url(&item)
        {
            return Ok(url);
        }
        let remote = engine
            .client()
            .get(item_id)
            .await
            .map_err(|e| engine_error(EngineError::Drive(e), item_id))?;
        Ok(remote
            .web_view_link
            .unwrap_or_else(|| format!("https://drive.google.com/open?id={item_id}")))
    }

    pub async fn cloud_open(&self, account: &str, item_id: &str) -> Result<(), ServiceError> {
        let engine = self.account_engine(account).await?;
        let link = self.cloud_link_for(&engine, item_id).await?;
        self.open(link);
        Ok(())
    }

    pub async fn cloud_link(&self, account: &str, item_id: &str) -> Result<String, ServiceError> {
        let engine = self.account_engine(account).await?;
        self.cloud_link_for(&engine, item_id).await
    }
}
