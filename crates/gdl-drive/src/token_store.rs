//! Guarda das credenciais e dos tokens de cada conta. Nada vai para arquivo: em produção fica no
//! Secret Service (chaveiro do KDE/GNOME), nos testes fica na memória.

use std::collections::HashMap;
use std::fmt;
use std::fs;
use std::io::Write;
use std::os::unix::fs::OpenOptionsExt;
use std::path::PathBuf;
use std::sync::Mutex;

use async_trait::async_trait;
use serde::{Deserialize, Serialize};

use gdl_common::brand::PACKAGE;

/// Client ID e segredo do app no Google Cloud, informados pelo próprio usuário.
#[derive(Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct ClientCredentials {
    pub client_id: String,
    pub client_secret: String,
}

#[derive(Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct TokenSet {
    pub access_token: String,
    pub refresh_token: String,
    pub expires_at_ms: i64,
    pub email: String,
}

// O `Debug` nunca mostra segredos, para não vazarem em logs.
impl fmt::Debug for ClientCredentials {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("ClientCredentials")
            .field("client_id", &self.client_id)
            .finish_non_exhaustive()
    }
}

impl fmt::Debug for TokenSet {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("TokenSet")
            .field("email", &self.email)
            .field("expires_at_ms", &self.expires_at_ms)
            .finish_non_exhaustive()
    }
}

#[derive(Debug, thiserror::Error)]
pub enum TokenStoreError {
    #[error("erro no chaveiro do sistema: {0}")]
    Keyring(Box<oo7::Error>),
    #[error("credenciais guardadas ilegíveis: {0}")]
    Corrupt(#[from] serde_json::Error),
    #[error("erro ao guardar as credenciais: {0}")]
    Io(#[from] std::io::Error),
}

impl From<oo7::Error> for TokenStoreError {
    fn from(e: oo7::Error) -> Self {
        TokenStoreError::Keyring(Box::new(e))
    }
}

pub type Result<T> = std::result::Result<T, TokenStoreError>;

#[async_trait]
pub trait TokenStore: Send + Sync {
    async fn save(&self, account: &str, creds: &ClientCredentials, tokens: &TokenSet)
    -> Result<()>;
    async fn load(&self, account: &str) -> Result<Option<(ClientCredentials, TokenSet)>>;
    async fn delete(&self, account: &str) -> Result<()>;
}

/// O que fica guardado no chaveiro, como um único segredo JSON por conta.
#[derive(Serialize, Deserialize)]
struct Stored {
    creds: ClientCredentials,
    tokens: TokenSet,
}

/// O mesmo formato de `Stored`, por referência, para gravar sem copiar os segredos.
#[derive(Serialize)]
struct StoredRef<'a> {
    creds: &'a ClientCredentials,
    tokens: &'a TokenSet,
}

/// Chaveiro do sistema via Secret Service (D-Bus).
pub struct SecretServiceStore {
    keyring: oo7::Keyring,
}

impl SecretServiceStore {
    pub async fn new() -> Result<SecretServiceStore> {
        Ok(SecretServiceStore {
            keyring: oo7::Keyring::new().await?,
        })
    }

    fn attributes(account: &str) -> HashMap<&str, &str> {
        HashMap::from([("application", PACKAGE), ("account", account)])
    }
}

#[async_trait]
impl TokenStore for SecretServiceStore {
    async fn save(
        &self,
        account: &str,
        creds: &ClientCredentials,
        tokens: &TokenSet,
    ) -> Result<()> {
        let secret = serde_json::to_vec(&StoredRef { creds, tokens })?;
        let label = format!("Google Drive para Linux ({account})");
        self.keyring
            .create_item(&label, &Self::attributes(account), secret, true)
            .await?;
        Ok(())
    }

    async fn load(&self, account: &str) -> Result<Option<(ClientCredentials, TokenSet)>> {
        let Some(item) = self
            .keyring
            .search_items(&Self::attributes(account))
            .await?
            .into_iter()
            .next()
        else {
            return Ok(None);
        };
        let stored: Stored = serde_json::from_slice(&item.secret().await?)?;
        Ok(Some((stored.creds, stored.tokens)))
    }

    async fn delete(&self, account: &str) -> Result<()> {
        self.keyring.delete(&Self::attributes(account)).await?;
        Ok(())
    }
}

/// Guarda as credenciais num arquivo JSON privado (`0600`), para o modo headless (sem chaveiro
/// do sistema). A gravação é atômica (arquivo temporário + `rename`).
pub struct FileTokenStore {
    path: PathBuf,
    lock: Mutex<()>,
}

impl FileTokenStore {
    pub fn new(path: PathBuf) -> FileTokenStore {
        FileTokenStore {
            path,
            lock: Mutex::new(()),
        }
    }

    fn read_all(&self) -> Result<HashMap<String, Stored>> {
        match fs::read(&self.path) {
            Ok(bytes) => Ok(serde_json::from_slice(&bytes)?),
            Err(e) if e.kind() == std::io::ErrorKind::NotFound => Ok(HashMap::new()),
            Err(e) => Err(e.into()),
        }
    }

    fn write_all(&self, accounts: &HashMap<String, Stored>) -> Result<()> {
        let dir = self.path.parent().unwrap_or(std::path::Path::new("."));
        fs::create_dir_all(dir)?;
        let body = serde_json::to_vec_pretty(accounts)?;
        let tmp = self
            .path
            .with_extension(format!("{:016x}.tmp", rand::random::<u64>()));
        let mut file = fs::OpenOptions::new()
            .write(true)
            .create_new(true)
            .mode(0o600)
            .open(&tmp)?;
        let result = (|| -> std::io::Result<()> {
            file.write_all(&body)?;
            file.sync_all()?;
            drop(file);
            fs::rename(&tmp, &self.path)
        })();
        if result.is_err() {
            let _ = fs::remove_file(&tmp);
        }
        result.map_err(Into::into)
    }
}

#[async_trait]
impl TokenStore for FileTokenStore {
    async fn save(
        &self,
        account: &str,
        creds: &ClientCredentials,
        tokens: &TokenSet,
    ) -> Result<()> {
        let _guard = self.lock.lock().unwrap_or_else(|e| e.into_inner());
        let mut accounts = self.read_all()?;
        accounts.insert(
            account.into(),
            Stored {
                creds: creds.clone(),
                tokens: tokens.clone(),
            },
        );
        self.write_all(&accounts)
    }

    async fn load(&self, account: &str) -> Result<Option<(ClientCredentials, TokenSet)>> {
        let _guard = self.lock.lock().unwrap_or_else(|e| e.into_inner());
        Ok(self
            .read_all()?
            .remove(account)
            .map(|stored| (stored.creds, stored.tokens)))
    }

    async fn delete(&self, account: &str) -> Result<()> {
        let _guard = self.lock.lock().unwrap_or_else(|e| e.into_inner());
        let mut accounts = self.read_all()?;
        if accounts.remove(account).is_some() {
            self.write_all(&accounts)?;
        }
        Ok(())
    }
}

/// Guarda em memória, para testes.
#[derive(Default)]
pub struct MemoryStore {
    accounts: Mutex<HashMap<String, (ClientCredentials, TokenSet)>>,
}

impl MemoryStore {
    fn accounts(
        &self,
    ) -> std::sync::MutexGuard<'_, HashMap<String, (ClientCredentials, TokenSet)>> {
        self.accounts.lock().unwrap_or_else(|e| e.into_inner())
    }
}

#[async_trait]
impl TokenStore for MemoryStore {
    async fn save(
        &self,
        account: &str,
        creds: &ClientCredentials,
        tokens: &TokenSet,
    ) -> Result<()> {
        self.accounts()
            .insert(account.into(), (creds.clone(), tokens.clone()));
        Ok(())
    }

    async fn load(&self, account: &str) -> Result<Option<(ClientCredentials, TokenSet)>> {
        Ok(self.accounts().get(account).cloned())
    }

    async fn delete(&self, account: &str) -> Result<()> {
        self.accounts().remove(account);
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use std::os::unix::fs::PermissionsExt;

    use super::*;

    fn creds(id: &str) -> ClientCredentials {
        ClientCredentials {
            client_id: id.into(),
            client_secret: format!("segredo-{id}"),
        }
    }

    fn tokens(email: &str) -> TokenSet {
        TokenSet {
            access_token: format!("acesso-{email}"),
            refresh_token: format!("renova-{email}"),
            expires_at_ms: 1_700_000_000_000,
            email: email.into(),
        }
    }

    #[tokio::test]
    async fn file_store_round_trips_and_keeps_the_file_private() {
        let tmp = tempfile::tempdir().unwrap();
        let path = tmp.path().join("config/headless-tokens.json");
        let store = FileTokenStore::new(path.clone());

        assert_eq!(store.load("a@b.c").await.unwrap(), None);
        store
            .save("a@b.c", &creds("um"), &tokens("a@b.c"))
            .await
            .unwrap();
        assert_eq!(
            fs::metadata(&path).unwrap().permissions().mode() & 0o777,
            0o600
        );
        assert_eq!(
            store.load("a@b.c").await.unwrap(),
            Some((creds("um"), tokens("a@b.c")))
        );

        store
            .save("b@c.d", &creds("dois"), &tokens("b@c.d"))
            .await
            .unwrap();
        store.delete("a@b.c").await.unwrap();
        assert_eq!(store.load("a@b.c").await.unwrap(), None);
        assert_eq!(
            store.load("b@c.d").await.unwrap(),
            Some((creds("dois"), tokens("b@c.d")))
        );
        assert!(fs::read_to_string(&path).unwrap().contains("b@c.d"));
    }

    #[tokio::test]
    async fn file_store_reports_corrupt_credentials_without_losing_them() {
        let tmp = tempfile::tempdir().unwrap();
        let path = tmp.path().join("tokens.json");
        fs::write(&path, b"nao e json").unwrap();
        let store = FileTokenStore::new(path.clone());
        assert!(matches!(
            store.load("a@b.c").await,
            Err(TokenStoreError::Corrupt(_))
        ));
        assert_eq!(fs::read(&path).unwrap(), b"nao e json");
    }
}
