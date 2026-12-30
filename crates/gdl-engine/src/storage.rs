//! Operações do visor de armazenamento: restaurar itens da lixeira, apagar de vez e esvaziar a
//! lixeira do Drive, mantendo o banco e o cache locais em dia.

use std::collections::BTreeSet;

use gdl_drive::client::{Change, DriveError};
use gdl_store::{ItemId, LocalState};

use crate::changes::apply_changes;
use crate::engine::Engine;
use crate::uploads::is_local_id;
use crate::{EngineError, Result};

impl Engine {
    /// Tira o item da lixeira do Drive e o devolve ao banco local (mesmo que ele ainda não
    /// estivesse indexado).
    pub async fn restore_from_trash(&self, id: &ItemId) -> Result<()> {
        if is_local_id(id) {
            self.untrash(id).await?;
            return Ok(());
        }
        let restored = self.client.set_trashed(&id.0, false).await?;
        apply_changes(&self.store, vec![Change::Upsert(Box::new(restored))])?;
        Ok(())
    }

    /// Manda para a lixeira um item que pode não estar no banco local (por exemplo, um arquivo
    /// novo vindo da lista de mais pesados antes da consulta de mudanças).
    pub async fn trash_from_storage(&self, id: &ItemId) -> Result<()> {
        if self.store.get(id)?.is_some() {
            return self.trash(id).await;
        }
        let trashed = self.client.set_trashed(&id.0, true).await?;
        apply_changes(&self.store, vec![Change::Upsert(Box::new(trashed))])?;
        Ok(())
    }

    /// Apaga o item de vez no Drive e tira do banco local a árvore inteira (com o cache). Itens
    /// com edição local ainda não enviada são recusados para não perder dados.
    pub async fn delete_permanently(&self, id: &ItemId) -> Result<()> {
        if is_local_id(id) {
            return self.empty_from_trash(id).await;
        }
        if self.subtree_has_unsent_changes(id)? {
            return Err(EngineError::LocalEdits);
        }
        match self.client.delete_permanent(&id.0).await {
            Ok(()) | Err(DriveError::NotFound) => {}
            Err(e) => return Err(EngineError::Drive(e)),
        }
        if self.store.get(id)?.is_some() {
            self.forget_subtree(id).await?;
        }
        Ok(())
    }

    /// Esvazia a lixeira do Meu Drive e tira do banco local os itens que estavam lá. Os itens
    /// que só existem na lixeira local (nunca subiram) e os que têm edição local ficam.
    pub async fn empty_drive_trash(&self) -> Result<()> {
        self.client.empty_trash().await?;
        for item in self.store.trashed()? {
            if is_local_id(&item.id)
                || item.local_state != LocalState::Clean
                || self.subtree_has_unsent_changes(&item.id)?
                || self.store.get(&item.id)?.is_none()
            {
                continue;
            }
            self.forget_subtree(&item.id).await?;
        }
        Ok(())
    }

    /// Algum item da árvore tem edição local ainda não enviada?
    fn subtree_has_unsent_changes(&self, id: &ItemId) -> Result<bool> {
        for item_id in self.store.subtree_ids(id)? {
            if let Some(item) = self.store.get(&item_id)?
                && !matches!(item.local_state, LocalState::Clean | LocalState::LocalOnly)
            {
                return Ok(true);
            }
        }
        Ok(false)
    }

    /// Remove `id` e tudo abaixo dele do banco e do cache.
    async fn forget_subtree(&self, id: &ItemId) -> Result<()> {
        let ids = self.store.subtree_ids(id)?;
        let mut parents = BTreeSet::new();
        for item_id in &ids {
            if let Some(item) = self.store.get(item_id)?
                && let Some(parent) = item.parent
            {
                parents.insert(parent);
            }
            self.cache.discard(item_id).await?;
            self.store.remove_item(item_id)?;
        }
        self.store.recompute_local_names(parents.iter())?;
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use gdl_fake_drive::FakeDrive;
    use gdl_store::ItemId;

    use super::*;
    use crate::testutil::indexed_engine;

    #[tokio::test]
    async fn delete_permanently_removes_the_local_subtree_and_refuses_dirty_items() {
        let fake = FakeDrive::start().await;
        let folder = fake.add_folder(&fake.root_id(), "Pasta");
        let file = fake.add_file(&folder, "a.txt", b"abc".to_vec());
        let dirty = fake.add_file(&fake.root_id(), "b.txt", b"def".to_vec());
        let (engine, _tmp) = indexed_engine(&fake).await;
        let file_id = ItemId(file.clone());
        engine.cache().ensure_full(&file_id).await.unwrap();

        fake.trash_remote(&folder);
        engine
            .delete_permanently(&ItemId(folder.clone()))
            .await
            .unwrap();

        assert!(!fake.exists(&folder), "a pasta saiu do Drive");
        assert!(!fake.exists(&file), "os filhos saíram do Drive");
        assert!(engine.store().get(&file_id).unwrap().is_none());
        assert!(engine.store().get(&ItemId(folder)).unwrap().is_none());
        assert!(
            !engine.cache().local_path(&file_id).exists(),
            "o conteúdo local saiu junto"
        );

        let dirty_id = ItemId(dirty.clone());
        let mut item = engine.store().get(&dirty_id).unwrap().unwrap();
        item.local_state = LocalState::Dirty;
        engine.store().upsert_item(&item).unwrap();
        let err = engine.delete_permanently(&dirty_id).await.unwrap_err();
        assert!(matches!(err, EngineError::LocalEdits), "{err:?}");
        assert!(fake.exists(&dirty), "o item com edição local fica no Drive");
    }

    #[tokio::test]
    async fn restore_from_trash_updates_known_items_and_does_not_fail_for_unknown_ones() {
        let fake = FakeDrive::start().await;
        let known = fake.add_file(&fake.root_id(), "conhecido.txt", b"1".to_vec());
        let (engine, _tmp) = indexed_engine(&fake).await;

        fake.trash_remote(&known);
        engine
            .restore_from_trash(&ItemId(known.clone()))
            .await
            .unwrap();
        assert_eq!(fake.meta(&known)["trashed"], false);
        assert!(!engine.store().get(&ItemId(known)).unwrap().unwrap().trashed);

        let unknown = fake.add_file(&fake.root_id(), "novo.txt", b"2".to_vec());
        fake.trash_remote(&unknown);
        engine
            .restore_from_trash(&ItemId(unknown.clone()))
            .await
            .unwrap();
        assert_eq!(fake.meta(&unknown)["trashed"], false);
        let restored = engine.store().get(&ItemId(unknown)).unwrap().unwrap();
        assert!(!restored.trashed, "o item restaurado entra no banco local");
    }

    #[tokio::test]
    async fn trash_from_storage_works_for_an_item_not_yet_in_the_store() {
        let fake = FakeDrive::start().await;
        let (engine, _tmp) = indexed_engine(&fake).await;
        let unknown = fake.add_file(&fake.root_id(), "externo.txt", b"x".to_vec());

        engine
            .trash_from_storage(&ItemId(unknown.clone()))
            .await
            .unwrap();

        assert_eq!(fake.meta(&unknown)["trashed"], true);
        assert!(
            engine
                .store()
                .get(&ItemId(unknown))
                .unwrap()
                .unwrap()
                .trashed
        );
    }

    #[tokio::test]
    async fn empty_drive_trash_removes_only_trashed_remote_items_from_the_store() {
        let fake = FakeDrive::start().await;
        let root = fake.root_id();
        let gone = fake.add_file(&root, "lixo.txt", b"1".to_vec());
        let kept = fake.add_file(&root, "vivo.txt", b"2".to_vec());
        let (engine, _tmp) = indexed_engine(&fake).await;
        fake.trash_remote(&gone);
        let gone_id = ItemId(gone.clone());
        let mut item = engine.store().get(&gone_id).unwrap().unwrap();
        item.trashed = true;
        engine.store().upsert_item(&item).unwrap();

        engine.empty_drive_trash().await.unwrap();

        assert!(!fake.exists(&gone));
        assert!(fake.exists(&kept));
        assert!(engine.store().get(&gone_id).unwrap().is_none());
        assert!(engine.store().get(&ItemId(kept)).unwrap().is_some());
    }
}
