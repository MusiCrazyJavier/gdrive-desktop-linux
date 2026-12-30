//! Visor de armazenamento: cota, lixeira do Meu Drive e arquivos mais pesados, com a vista
//! prévia pelas miniaturas que o Google já gera (sem baixar o conteúdo).

use gdl_drive::client::StorageRemote;
use gdl_engine::EngineError;
use gdl_ipc::{ServiceError, StorageItem, StorageOverview};
use gdl_store::ItemId;

use super::{Daemon, engine_error, failed};

/// Quantos arquivos a lista dos mais pesados devolve.
const HEAVY_LIMIT: usize = 20;
/// Lado pedido ao Google para a miniatura da vista prévia.
const PREVIEW_SIZE: u32 = 512;

fn item_from_remote(item: StorageRemote) -> StorageItem {
    StorageItem {
        id: item.id,
        name: item.name,
        mime: item.mime_type,
        size: item.size,
        modified_ms: item.modified_ms,
        is_folder: item.is_folder,
        has_thumbnail: item.has_thumbnail,
    }
}

/// Confere o ID antes de montar o caminho da API: nada de barras, consultas ou `..` vindos de
/// uma chamada D-Bus.
fn drive_id(item_id: &str) -> Result<&str, ServiceError> {
    let valid = !item_id.is_empty()
        && item_id.len() <= 256
        && item_id != "trash"
        && item_id
            .bytes()
            .all(|b| b.is_ascii_alphanumeric() || b == b'-' || b == b'_');
    if valid {
        Ok(item_id)
    } else {
        Err(ServiceError::InvalidArgs("item_id".into()))
    }
}

impl Daemon {
    pub async fn storage_overview(&self, account: &str) -> Result<StorageOverview, ServiceError> {
        let engine = self.account_engine(account).await?;
        let about = engine.about().await.map_err(failed)?;
        Ok(StorageOverview {
            quota_used: about.quota_used,
            quota_total: about
                .quota_total
                .map_or(-1, |total| i64::try_from(total).unwrap_or(i64::MAX)),
            drive_used: about.quota_drive_used,
            trash_used: about.quota_trash_used,
        })
    }

    pub async fn trash_list(&self, account: &str) -> Result<Vec<StorageItem>, ServiceError> {
        let engine = self.account_engine(account).await?;
        let items = engine
            .client()
            .list_trash()
            .await
            .map_err(|e| failed(EngineError::Drive(e)))?;
        Ok(items.into_iter().map(item_from_remote).collect())
    }

    pub async fn storage_heavy(&self, account: &str) -> Result<Vec<StorageItem>, ServiceError> {
        let engine = self.account_engine(account).await?;
        let items = engine
            .client()
            .heavy_files(HEAVY_LIMIT)
            .await
            .map_err(|e| failed(EngineError::Drive(e)))?;
        Ok(items.into_iter().map(item_from_remote).collect())
    }

    pub async fn storage_preview(
        &self,
        account: &str,
        item_id: &str,
    ) -> Result<Vec<u8>, ServiceError> {
        let item_id = drive_id(item_id)?;
        let engine = self.account_engine(account).await?;
        let image = engine
            .client()
            .item_thumbnail(item_id, PREVIEW_SIZE)
            .await
            .map_err(|e| engine_error(EngineError::Drive(e), item_id))?;
        Ok(image.map_or_else(Vec::new, |bytes| bytes.to_vec()))
    }

    pub async fn trash_restore(&self, account: &str, item_id: &str) -> Result<(), ServiceError> {
        let item_id = drive_id(item_id)?;
        let engine = self.account_engine(account).await?;
        engine
            .restore_from_trash(&ItemId(item_id.to_string()))
            .await
            .map_err(|e| engine_error(e, item_id))
    }

    pub async fn trash_delete(&self, account: &str, item_id: &str) -> Result<(), ServiceError> {
        let item_id = drive_id(item_id)?;
        let engine = self.account_engine(account).await?;
        let id = ItemId(item_id.to_string());
        let remote = engine
            .client()
            .get(&id.0)
            .await
            .map_err(|e| engine_error(EngineError::Drive(e), item_id))?;
        if !remote.trashed {
            return Err(ServiceError::Refused("not-trashed".into()));
        }
        engine
            .delete_permanently(&id)
            .await
            .map_err(|e| engine_error(e, item_id))
    }

    pub async fn empty_trash(&self, account: &str) -> Result<(), ServiceError> {
        let engine = self.account_engine(account).await?;
        engine.empty_drive_trash().await.map_err(failed)
    }
}
