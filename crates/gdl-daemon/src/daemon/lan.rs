//! Caché cooperativa na rede local: chave por conta, anúncio UDP, servidor de inventário e
//! fonte de trechos para o cache do motor.

use std::collections::HashMap;
use std::net::{Ipv4Addr, SocketAddr};
use std::os::unix::fs::FileExt;
use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex};
use std::time::Duration;

use async_trait::async_trait;
use gdl_common::time::now_ms;
use gdl_engine::cache::PeerSource;
use gdl_engine::engine::Engine;
use gdl_ipc::LanStatus;
use gdl_lan::{
    AccountKey, Announce, Identity, PeerContent, PeerServer, PeerSession, PeerSummary, PeerTable,
    SharedFile, discovery_socket, send_announce,
};
use gdl_store::{ItemId, ItemKind, LocalState};
use tokio_util::sync::CancellationToken;

use super::{Daemon, failed};
use gdl_ipc::ServiceError;

const LAN_KEY_PROP: &str = "gdl.lan_key";
/// Quanto tempo um vizinho sem novo anúncio/verificação ainda aparece no painel.
const PEER_TTL_MS: i64 = 15_000;
const PEER_STATUS_TTL_MS: i64 = 30_000;
const ANNOUNCE_EVERY: Duration = Duration::from_secs(2);
/// De quanto em quanto tempo o serviço confere no Drive se outro equipamento trocou a chave.
const KEY_REFRESH_MS: i64 = 30_000;

/// Contadores e vizinhos autenticados de uma conta, mantidos entre paradas do serviço.
#[derive(Default)]
struct LanCounters {
    downloaded: AtomicU64,
    served: AtomicU64,
    /// `device_id` → (nome, último contato autenticado em ms).
    verified: Mutex<HashMap<String, (String, i64)>>,
}

impl LanCounters {
    fn note_peer(&self, peer: &PeerSummary) {
        self.verified
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .insert(peer.device_id.clone(), (peer.device_name.clone(), now_ms()));
    }
}

#[derive(Default)]
pub(super) struct LanState {
    running: HashMap<String, Running>,
    keys: HashMap<String, AccountKey>,
    counters: HashMap<String, Arc<LanCounters>>,
    last_key_check: HashMap<String, i64>,
}

struct Running {
    engine: Arc<Engine>,
    sharing: bool,
    download: bool,
    stop: CancellationToken,
    folder: String,
    key: AccountKey,
}

impl Daemon {
    /// Observa contas e `LanSharing`/`LanDownload`, subindo e parando o serviço de cada conta.
    pub(super) fn watch_lan(self: &Arc<Self>) {
        let daemon = Arc::downgrade(self);
        tokio::spawn(async move {
            loop {
                let Some(daemon) = daemon.upgrade() else {
                    break;
                };
                daemon.sync_lan_services().await;
                drop(daemon);
                tokio::time::sleep(Duration::from_secs(1)).await;
            }
        });
    }

    pub(super) fn stop_lan_account(&self, email: &str) {
        let running = {
            let mut state = self.lan.lock().unwrap_or_else(|e| e.into_inner());
            state.running.remove(email)
        };
        if let Some(running) = running {
            running.stop.cancel();
            running.engine.set_peer_source(None);
        }
    }

    pub(super) fn stop_lan_services(&self) {
        let running: Vec<Running> = {
            let mut state = self.lan.lock().unwrap_or_else(|e| e.into_inner());
            state.running.drain().map(|(_, running)| running).collect()
        };
        for running in running {
            running.stop.cancel();
            running.engine.set_peer_source(None);
        }
    }

    async fn sync_lan_services(self: &Arc<Self>) {
        let prefs = self.prefs();
        let (sharing, download) = (prefs.lan_sharing, prefs.lan_download);
        let accounts: Vec<(String, Arc<Engine>)> = {
            let accounts = self.accounts.lock().await;
            accounts
                .iter()
                .map(|a| (a.email.clone(), a.engine.clone()))
                .collect()
        };
        let stale: Vec<String> = {
            let mut state = self.lan.lock().unwrap_or_else(|e| e.into_inner());
            let keep = |email: &str, running: &Running| {
                (sharing || download)
                    && running.sharing == sharing
                    && running.download == download
                    && accounts
                        .iter()
                        .any(|(e, engine)| e == email && Arc::ptr_eq(engine, &running.engine))
            };
            let stale: Vec<String> = state
                .running
                .iter()
                .filter(|(email, running)| !keep(email, running))
                .map(|(email, _)| email.clone())
                .collect();
            for email in &stale {
                if let Some(running) = state.running.remove(email) {
                    running.stop.cancel();
                    running.engine.set_peer_source(None);
                }
            }
            stale
        };
        if !(sharing || download) {
            return;
        }
        // Outro dispositivo pode ter regenerado a chave; confere de tempos em tempos e reinicia
        // o serviço local com a chave nova.
        let now = now_ms();
        let due: Vec<(String, Arc<Engine>, String, AccountKey)> = {
            let mut state = self.lan.lock().unwrap_or_else(|e| e.into_inner());
            let due: Vec<_> = state
                .running
                .iter()
                .filter(|(email, _)| {
                    now.saturating_sub(state.last_key_check.get(*email).copied().unwrap_or(0))
                        >= KEY_REFRESH_MS
                })
                .map(|(email, running)| {
                    (
                        email.clone(),
                        running.engine.clone(),
                        running.folder.clone(),
                        running.key.clone(),
                    )
                })
                .collect();
            for (email, ..) in &due {
                state.last_key_check.insert(email.clone(), now);
            }
            due
        };
        for (email, engine, folder, current) in due {
            let Ok(props) = engine.client().app_properties(&folder).await else {
                continue;
            };
            let Some(text) = props.get(LAN_KEY_PROP) else {
                continue;
            };
            if text == &current.to_base64() {
                continue;
            }
            let Ok(new_key) = AccountKey::from_base64(text) else {
                continue;
            };
            let old = {
                let mut state = self.lan.lock().unwrap_or_else(|e| e.into_inner());
                let same = state
                    .running
                    .get(&email)
                    .is_some_and(|running| running.key == current);
                if same {
                    state.keys.insert(email.clone(), new_key);
                    state.running.remove(&email)
                } else {
                    None
                }
            };
            if let Some(running) = old {
                tracing::info!(
                    conta = email,
                    "chave da rede local mudou em outro equipamento"
                );
                running.stop.cancel();
                running.engine.set_peer_source(None);
            }
        }
        for (email, engine) in accounts {
            let already = self
                .lan
                .lock()
                .unwrap_or_else(|e| e.into_inner())
                .running
                .contains_key(&email);
            if already || stale.iter().any(|e| e == &email) {
                continue;
            }
            if let Some(running) = self
                .start_lan_service(&email, engine, sharing, download)
                .await
            {
                self.lan
                    .lock()
                    .unwrap_or_else(|e| e.into_inner())
                    .running
                    .insert(email, running);
            }
        }
    }

    async fn start_lan_service(
        self: &Arc<Self>,
        email: &str,
        engine: Arc<Engine>,
        sharing: bool,
        download: bool,
    ) -> Option<Running> {
        let folder = match self.computer_folder(&engine).await {
            Ok(folder) => folder,
            Err(e) => {
                tracing::debug!(erro = %e, conta = email, "cache local: sem pasta de apoio ainda");
                return None;
            }
        };
        let key = match self.lan_key(email, &engine, &folder).await {
            Ok(key) => key,
            Err(e) => {
                tracing::debug!(erro = %e, conta = email, "cache local: sem chave da conta ainda");
                return None;
            }
        };
        let counters = self
            .lan
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .counters
            .entry(email.to_owned())
            .or_default()
            .clone();
        let identity = Identity::with_device_id(
            key.clone(),
            email,
            format!("pc-{}", self.config.computer.id),
            self.config.computer.name.clone(),
        );
        let table = Arc::new(Mutex::new(PeerTable::new(&identity, PEER_TTL_MS)));
        let source = Arc::new(LanPeerSource {
            identity: identity.clone(),
            table: table.clone(),
            enabled: download,
            counters: counters.clone(),
        });
        let stop = CancellationToken::new();
        let mut port = 0u16;
        if sharing {
            let content = Arc::new(CacheContent {
                engine: engine.clone(),
                counters: counters.clone(),
            });
            let server = match PeerServer::bind(identity.clone(), content).await {
                Ok(server) => server,
                Err(e) => {
                    tracing::warn!(erro = %e, conta = email, "não deu para abrir o servidor local");
                    return None;
                }
            };
            match server.local_addr() {
                Ok(addr) => port = addr.port(),
                Err(e) => {
                    tracing::warn!(erro = %e, "servidor local sem endereço");
                    return None;
                }
            }
            let token = stop.child_token();
            tokio::spawn(async move {
                if let Err(e) = server.run(token).await {
                    tracing::warn!(erro = %e, "servidor local parou");
                }
            });
        }
        let socket = match discovery_socket(gdl_lan::DISCOVERY_PORT) {
            Ok(socket) => socket,
            Err(e) => {
                tracing::warn!(erro = %e, "não deu para abrir a descoberta na rede local");
                stop.cancel();
                return None;
            }
        };
        let token = stop.child_token();
        let announce_identity = identity.clone();
        let peer_table = table.clone();
        let discovery_counters = counters.clone();
        tokio::spawn(async move {
            let broadcast: SocketAddr =
                SocketAddr::from((Ipv4Addr::BROADCAST, gdl_lan::DISCOVERY_PORT));
            let mut ticker = tokio::time::interval(ANNOUNCE_EVERY);
            ticker.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Skip);
            let mut buf = [0u8; 2048];
            let mut probed: HashMap<String, i64> = HashMap::new();
            loop {
                tokio::select! {
                    () = token.cancelled() => break,
                    _ = ticker.tick() => {
                        if sharing
                            && let Err(e) = send_announce(&socket, &announce_identity, port, broadcast).await
                        {
                            tracing::debug!(erro = %e, "anúncio na rede local falhou");
                        }
                        let now = now_ms();
                        peer_table
                            .lock()
                            .unwrap_or_else(|e| e.into_inner())
                            .expire(now);
                        let peers = peer_table
                            .lock()
                            .unwrap_or_else(|e| e.into_inner())
                            .peers(now);
                        for (announce, addr) in peers {
                            if probed
                                .get(&announce.device_id)
                                .is_some_and(|seen| now.saturating_sub(*seen) < 5_000)
                            {
                                continue;
                            }
                            probed.insert(announce.device_id.clone(), now);
                            let (identity, counters) =
                                (announce_identity.clone(), discovery_counters.clone());
                            let addr = SocketAddr::new(addr.ip(), addr.port());
                            tokio::spawn(async move {
                                if let Ok(Ok(session)) = tokio::time::timeout(
                                    Duration::from_secs(2),
                                    PeerSession::connect(&identity, addr),
                                )
                                .await
                                {
                                    counters.note_peer(session.remote());
                                }
                            });
                        }
                    }
                    received = socket.recv_from(&mut buf) => match received {
                        Ok((len, from)) => {
                            if !download {
                                continue;
                            }
                            let Some(announce) = Announce::decode(&buf[..len]) else {
                                continue;
                            };
                            if announce.account != announce_identity.account
                                || announce.device_id == announce_identity.device_id
                            {
                                continue;
                            }
                            let addr = SocketAddr::new(from.ip(), announce.port);
                            peer_table
                                .lock()
                                .unwrap_or_else(|e| e.into_inner())
                                .observe(announce, addr, now_ms());
                        }
                        Err(e) => {
                            tracing::debug!(erro = %e, "descoberta na rede local parou");
                            break;
                        }
                    }
                }
            }
        });
        engine.set_peer_source(Some(source));
        tracing::info!(
            conta = email,
            porta = port,
            compartilha = sharing,
            baixa = download,
            "cache local ativo"
        );
        Some(Running {
            engine,
            sharing,
            download,
            stop,
            folder,
            key,
        })
    }

    /// A chave secreta da conta para a rede local, guardada nas `appProperties` da pasta de
    /// apoio "Computadores" (privada do app) para os outros dispositivos da mesma conta.
    async fn lan_key(
        &self,
        email: &str,
        engine: &Arc<Engine>,
        folder: &str,
    ) -> Result<AccountKey, ServiceError> {
        if let Some(key) = self
            .lan
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .keys
            .get(email)
            .cloned()
        {
            return Ok(key);
        }
        let props = engine
            .client()
            .app_properties(folder)
            .await
            .map_err(failed)?;
        let key = match props.get(LAN_KEY_PROP) {
            Some(text) => AccountKey::from_base64(text)
                .map_err(|_| ServiceError::Failed("chave da rede local inválida".into()))?,
            None => {
                let key = AccountKey::generate();
                engine
                    .client()
                    .set_app_properties(folder, &[(LAN_KEY_PROP, &key.to_base64())])
                    .await
                    .map_err(failed)?;
                key
            }
        };
        self.lan
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .keys
            .insert(email.to_owned(), key.clone());
        Ok(key)
    }

    /// Estado agregado da rede local para o painel das Preferências.
    pub(crate) async fn lan_status(&self) -> LanStatus {
        let prefs = self.prefs();
        let emails: Vec<String> = {
            let accounts = self.accounts.lock().await;
            accounts.iter().map(|a| a.email.clone()).collect()
        };
        let now = now_ms();
        let mut peers = Vec::new();
        let (mut downloaded, mut served) = (0u64, 0u64);
        {
            let state = self.lan.lock().unwrap_or_else(|e| e.into_inner());
            for email in &emails {
                let Some(counters) = state.counters.get(email) else {
                    continue;
                };
                downloaded = downloaded.saturating_add(counters.downloaded.load(Ordering::Relaxed));
                served = served.saturating_add(counters.served.load(Ordering::Relaxed));
                if prefs.lan_download || prefs.lan_sharing {
                    let verified = counters.verified.lock().unwrap_or_else(|e| e.into_inner());
                    for (name, seen) in verified.values() {
                        if now.saturating_sub(*seen) <= PEER_STATUS_TTL_MS {
                            peers.push(name.clone());
                        }
                    }
                }
            }
        }
        peers.sort();
        peers.dedup();
        LanStatus {
            download: prefs.lan_download,
            sharing: prefs.lan_sharing,
            peers,
            downloaded_bytes: downloaded,
            served_bytes: served,
        }
    }

    /// Gera uma chave nova para cada conta conectada; os outros equipamentos a buscam no Drive
    /// na próxima verificação periódica.
    pub(crate) async fn regenerate_lan_key(self: &Arc<Self>) -> Result<(), ServiceError> {
        let accounts: Vec<(String, Arc<Engine>)> = {
            let accounts = self.accounts.lock().await;
            accounts
                .iter()
                .map(|a| (a.email.clone(), a.engine.clone()))
                .collect()
        };
        if accounts.is_empty() {
            return Err(ServiceError::NotLoggedIn(
                self.i18n.tr("not-logged-in", &[]),
            ));
        }
        for (email, engine) in accounts {
            let folder = self.computer_folder(&engine).await?;
            let key = AccountKey::generate();
            engine
                .client()
                .set_app_properties(&folder, &[(LAN_KEY_PROP, &key.to_base64())])
                .await
                .map_err(failed)?;
            self.stop_lan_account(&email);
            let mut state = self.lan.lock().unwrap_or_else(|e| e.into_inner());
            state.keys.insert(email.clone(), key);
            state.last_key_check.insert(email, now_ms());
        }
        Ok(())
    }
}

struct LanPeerSource {
    identity: Identity,
    table: Arc<Mutex<PeerTable>>,
    enabled: bool,
    counters: Arc<LanCounters>,
}

#[async_trait]
impl PeerSource for LanPeerSource {
    async fn read_range(
        &self,
        id: &str,
        md5: &str,
        size: u64,
        start: u64,
        end: u64,
    ) -> Option<Vec<u8>> {
        if !self.enabled {
            return None;
        }
        let peers: Vec<SocketAddr> = self
            .table
            .lock()
            .unwrap_or_else(|e| e.into_inner())
            .peers(now_ms())
            .into_iter()
            .map(|(_, addr)| SocketAddr::new(addr.ip(), addr.port()))
            .collect();
        for addr in peers {
            let connect = tokio::time::timeout(
                Duration::from_secs(1),
                PeerSession::connect(&self.identity, addr),
            );
            let Ok(Ok(mut session)) = connect.await else {
                continue;
            };
            self.counters.note_peer(session.remote());
            let inventory = tokio::time::timeout(Duration::from_secs(3), session.inventory());
            let Ok(Ok(files)) = inventory.await else {
                continue;
            };
            if !files.iter().any(|f| {
                f.id == id
                    && f.size == size
                    && f.md5.eq_ignore_ascii_case(md5)
                    && f.covers(start, end)
            }) {
                continue;
            }
            let read = tokio::time::timeout(Duration::from_secs(10), session.read(id, start, end));
            if let Ok(Ok(bytes)) = read.await {
                self.counters
                    .downloaded
                    .fetch_add(bytes.len() as u64, Ordering::Relaxed);
                return Some(bytes);
            }
        }
        None
    }
}

struct CacheContent {
    engine: Arc<Engine>,
    counters: Arc<LanCounters>,
}

#[async_trait]
impl PeerContent for CacheContent {
    fn inventory(&self) -> Vec<SharedFile> {
        self.engine
            .store()
            .cached_files_with_ranges()
            .unwrap_or_default()
            .into_iter()
            .filter_map(|cached| {
                let md5 = cached.item.md5?;
                Some(SharedFile {
                    id: cached.item.id.0,
                    size: cached.item.size,
                    md5,
                    ranges: cached.ranges,
                })
            })
            .collect()
    }

    async fn read(&self, id: &str, start: u64, end: u64) -> Result<Vec<u8>, String> {
        let item_id = ItemId(id.to_string());
        let item = self
            .engine
            .store()
            .get(&item_id)
            .map_err(|e| e.to_string())?
            .ok_or("arquivo não oferecido")?;
        if !matches!(item.kind, ItemKind::File)
            || item.local_state != LocalState::Clean
            || item.md5.is_none()
            || item.size == 0
        {
            return Err("arquivo não oferecido".into());
        }
        if start >= end || end > item.size {
            return Err("trecho fora do arquivo".into());
        }
        if !self
            .engine
            .store()
            .ranges_missing(&item_id, start, end)
            .map_err(|e| e.to_string())?
            .is_empty()
        {
            return Err("trecho não disponível".into());
        }
        let path = self.engine.cache().local_path(&item_id);
        let bytes = tokio::task::spawn_blocking(move || -> std::io::Result<Vec<u8>> {
            let file = std::fs::File::open(path)?;
            let mut buf = vec![0u8; (end - start) as usize];
            file.read_exact_at(&mut buf, start)?;
            Ok(buf)
        })
        .await
        .map_err(|e| e.to_string())?
        .map_err(|e| e.to_string())?;
        self.counters
            .served
            .fetch_add(bytes.len() as u64, Ordering::Relaxed);
        Ok(bytes)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::testutil::Harness;

    #[tokio::test(flavor = "multi_thread", worker_threads = 4)]
    async fn cache_content_offers_only_complete_clean_files() {
        let h = Harness::new().await;
        let root = h.fake.root_id();
        let file_id = h
            .fake
            .add_file(&root, "compartilhar.bin", vec![7u8; 300 * 1024]);
        h.logged_in().await;
        let engine = h.daemon.account_engine("").await.unwrap();
        let item_id = ItemId(file_id.clone());
        let content = CacheContent {
            engine: engine.clone(),
            counters: Arc::new(LanCounters::default()),
        };

        assert!(content.inventory().is_empty(), "ainda não baixou");
        engine.cache().ensure_full(&item_id).await.unwrap();
        let inv = content.inventory();
        assert_eq!(inv.len(), 1);
        assert_eq!(inv[0].id, file_id);
        assert_eq!(inv[0].size, 300 * 1024);
        assert_eq!(
            inv[0].md5,
            engine.store().get(&item_id).unwrap().unwrap().md5.unwrap()
        );
        assert_eq!(inv[0].ranges, [(0, 300 * 1024)]);
        assert_eq!(
            content.read(&file_id, 10, 110).await.unwrap(),
            vec![7u8; 100]
        );

        // Edição local não é oferecida como se fosse a versão do Drive.
        engine
            .store()
            .set_local_state(&item_id, LocalState::Dirty)
            .unwrap();
        assert!(content.inventory().is_empty());
        assert!(content.read(&file_id, 0, 10).await.is_err());
    }

    #[tokio::test(flavor = "multi_thread", worker_threads = 4)]
    async fn cache_content_offers_partial_ranges_after_a_partial_read() {
        let h = Harness::new().await;
        let root = h.fake.root_id();
        let file_id = h
            .fake
            .add_file(&root, "grande.bin", vec![9u8; 2 * 1024 * 1024]);
        h.logged_in().await;
        let engine = h.daemon.account_engine("").await.unwrap();
        let item_id = ItemId(file_id.clone());
        let content = CacheContent {
            engine: engine.clone(),
            counters: Arc::new(LanCounters::default()),
        };

        assert_eq!(
            engine.cache().read(&item_id, 0, 10).await.unwrap().len(),
            10
        );
        let inv = content.inventory();
        assert_eq!(inv.len(), 1);
        assert_eq!(inv[0].ranges, [(0, 1024 * 1024)]);
        assert_eq!(
            content.read(&file_id, 100, 200).await.unwrap(),
            vec![9u8; 100]
        );
        assert!(matches!(
            content.read(&file_id, 1024 * 1024, 1024 * 1024 + 10).await,
            Err(message) if message.contains("não disponível")
        ));
    }
}
