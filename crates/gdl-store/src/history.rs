//! Histórico persistente dos últimos itens sincronizados e eliminados da conta.

use rusqlite::params;

use crate::{Result, Store};

/// Categoria "sincronizados" (subidos ou baixados).
pub const HISTORY_SYNCED: &str = "synced";
/// Categoria "eliminados".
pub const HISTORY_DELETED: &str = "deleted";

/// Ação de um item sincronizado: subiu da computadora para o Drive.
pub const HISTORY_UPLOADED: &str = "uploaded";
/// Ação de um item sincronizado: desceu do Drive para a computadora.
pub const HISTORY_DOWNLOADED: &str = "downloaded";
/// Ação de um item eliminado: foi para a lixeira do Drive.
pub const HISTORY_DRIVE_TRASH: &str = "drive-trash";
/// Ação de um item eliminado: foi para a lixeira da computadora.
pub const HISTORY_COMPUTER_TRASH: &str = "computer-trash";

/// Quantas linhas cada categoria guarda no banco (a tela mostra as 50 mais recentes).
const KEEP_PER_CATEGORY: usize = 100;

/// Uma linha do histórico de sincronização.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct HistoryRecord {
    pub time_ms: i64,
    pub name: String,
    /// Caminho completo local ou caminho lógico no Drive, para mostrar na linha.
    pub path: String,
    pub size: u64,
    /// `synced` ou `deleted`.
    pub category: String,
    /// `uploaded`, `downloaded`, `drive-trash` ou `computer-trash`.
    pub action: String,
    pub item_id: String,
    /// Tipo MIME quando conhecido (pastas, Documentos Google, atalhos).
    pub mime: String,
    pub is_dir: bool,
}

impl Store {
    /// Grava uma linha no histórico e descarta as mais antigas da mesma categoria.
    pub fn record_history(&self, record: &HistoryRecord) -> Result<()> {
        let conn = self.conn();
        conn.execute(
            "INSERT INTO sync_history \
             (time_ms, name, path, size, category, action, item_id, mime, is_dir) \
             VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9)",
            params![
                record.time_ms,
                record.name,
                record.path,
                record.size as i64,
                record.category,
                record.action,
                record.item_id,
                record.mime,
                record.is_dir,
            ],
        )?;
        conn.execute(
            "DELETE FROM sync_history WHERE category = ?1 AND id NOT IN (\
               SELECT id FROM sync_history WHERE category = ?1 \
               ORDER BY time_ms DESC, id DESC LIMIT ?2)",
            params![record.category, KEEP_PER_CATEGORY as i64],
        )?;
        Ok(())
    }

    /// As `limit` linhas mais recentes da categoria, mais recente primeiro.
    pub fn history(&self, category: &str, limit: usize) -> Result<Vec<HistoryRecord>> {
        let conn = self.conn();
        let mut stmt = conn.prepare_cached(
            "SELECT time_ms, name, path, size, category, action, item_id, mime, is_dir \
             FROM sync_history WHERE category = ?1 \
             ORDER BY time_ms DESC, id DESC LIMIT ?2",
        )?;
        let rows = stmt.query_map(params![category, limit as i64], |r| {
            Ok(HistoryRecord {
                time_ms: r.get(0)?,
                name: r.get(1)?,
                path: r.get(2)?,
                size: r.get::<_, i64>(3)? as u64,
                category: r.get(4)?,
                action: r.get(5)?,
                item_id: r.get(6)?,
                mime: r.get(7)?,
                is_dir: r.get(8)?,
            })
        })?;
        let mut out = Vec::new();
        for row in rows {
            out.push(row?);
        }
        Ok(out)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn record(name: &str, category: &str, time_ms: i64) -> HistoryRecord {
        HistoryRecord {
            time_ms,
            name: name.into(),
            path: format!("/tmp/{name}"),
            size: 10,
            category: category.into(),
            action: HISTORY_UPLOADED.into(),
            item_id: format!("id-{name}"),
            mime: String::new(),
            is_dir: false,
        }
    }

    #[test]
    fn history_is_newest_first_and_separate_by_category() {
        let tmp = tempfile::tempdir().unwrap();
        let store = Store::open(&tmp.path().join("db.sqlite")).unwrap();
        store
            .record_history(&record("a.txt", HISTORY_SYNCED, 1))
            .unwrap();
        store
            .record_history(&record("b.txt", HISTORY_SYNCED, 2))
            .unwrap();
        store
            .record_history(&record("c.txt", HISTORY_DELETED, 3))
            .unwrap();

        let synced = store.history(HISTORY_SYNCED, 50).unwrap();
        assert_eq!(
            synced.iter().map(|r| r.name.as_str()).collect::<Vec<_>>(),
            ["b.txt", "a.txt"]
        );
        let deleted = store.history(HISTORY_DELETED, 50).unwrap();
        assert_eq!(
            deleted.iter().map(|r| r.name.as_str()).collect::<Vec<_>>(),
            ["c.txt"]
        );
    }

    #[test]
    fn history_keeps_only_the_newest_per_category() {
        let tmp = tempfile::tempdir().unwrap();
        let store = Store::open(&tmp.path().join("db.sqlite")).unwrap();
        for n in 0..105 {
            store
                .record_history(&record(&format!("f{n}.txt"), HISTORY_SYNCED, n))
                .unwrap();
        }
        for n in 0..2 {
            store
                .record_history(&record(&format!("d{n}.txt"), HISTORY_DELETED, n))
                .unwrap();
        }
        let synced = store.history(HISTORY_SYNCED, 200).unwrap();
        assert_eq!(synced.len(), KEEP_PER_CATEGORY);
        assert_eq!(synced[0].name, "f104.txt");
        assert_eq!(synced.last().unwrap().name, "f5.txt");
        assert_eq!(store.history(HISTORY_DELETED, 50).unwrap().len(), 2);
    }
}
