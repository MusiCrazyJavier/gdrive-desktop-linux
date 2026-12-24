//! Caché cooperativa na rede local: identidade por conta, descoberta, aperto de mão
//! autenticado e servidor de inventário/trechos cifrados.
//!
//! A chave da conta é um segredo de 32 bytes compartilhado pelos dispositivos da mesma conta.
//! Ela autentica os dois lados com HMAC-SHA256 e deriva a chave de sessão; depois do aperto de
//! mão, cada mensagem viaja num quadro cifrado com ChaCha20-Poly1305 e contadores por sentido.
//! Nada de nomes de arquivo ou conteúdo aparece em texto claro na rede local.

use std::collections::HashMap;
use std::fmt;
use std::io::{self, Write};
use std::net::SocketAddr;
use std::path::Path;
use std::sync::Arc;
use std::time::Duration;

use async_trait::async_trait;
use base64::Engine;
use base64::engine::general_purpose::STANDARD as BASE64;
use gdl_common::hex;
use rand::Rng;
use ring::aead::{Aad, CHACHA20_POLY1305, LessSafeKey, Nonce, UnboundKey};
use ring::hmac::{self, HMAC_SHA256, Key};
use serde::de::DeserializeOwned;
use serde::{Deserialize, Serialize};
use tokio::io::{AsyncReadExt, AsyncWriteExt};
use tokio::net::{TcpListener, TcpStream, UdpSocket};
use tokio_util::sync::CancellationToken;

pub const PROTOCOL_VERSION: u8 = 1;
pub const KEY_BYTES: usize = 32;
/// Porta UDP padrão do anúncio de vizinhos.
pub const DISCOVERY_PORT: u16 = 39847;
/// Maior quadro de aperto de mão (JSON em texto claro).
const MAX_HANDSHAKE: usize = 4096;
/// Maior quadro cifrado (uma resposta com até 4 MiB em base64 cabe com folga).
pub const MAX_FRAME: usize = 8 * 1024 * 1024;
/// Maior trecho pedido de uma vez (o cache usa blocos de 1 MiB).
pub const MAX_READ: u64 = 4 * 1024 * 1024;
const HANDSHAKE_TIMEOUT: Duration = Duration::from_secs(5);

#[derive(Debug, thiserror::Error)]
pub enum LanError {
    #[error(transparent)]
    Io(#[from] io::Error),
    #[error(transparent)]
    Json(#[from] serde_json::Error),
    #[error("erro de criptografia")]
    Crypto,
    #[error("acesso negado")]
    Denied,
    #[error("o outro lado recusou: {0}")]
    Remote(String),
    #[error("tempo esgotado")]
    Timeout,
    #[error("protocolo inválido: {0}")]
    Protocol(String),
    #[error("arquivo não oferecido")]
    NotFound,
    #[error("trecho inválido")]
    InvalidRange,
    #[error("chave da conta inválida")]
    InvalidKey,
}

pub type Result<T> = std::result::Result<T, LanError>;

/// Chave secreta de 32 bytes compartilhada pelos dispositivos de uma conta.
#[derive(Clone, PartialEq, Eq)]
pub struct AccountKey([u8; KEY_BYTES]);

impl fmt::Debug for AccountKey {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str("AccountKey(<redigida>)")
    }
}

impl AccountKey {
    pub fn generate() -> AccountKey {
        let mut bytes = [0u8; KEY_BYTES];
        rand::rng().fill_bytes(&mut bytes);
        AccountKey(bytes)
    }

    pub fn from_bytes(bytes: [u8; KEY_BYTES]) -> AccountKey {
        AccountKey(bytes)
    }

    pub fn to_base64(&self) -> String {
        BASE64.encode(self.0)
    }

    pub fn from_base64(text: &str) -> Result<AccountKey> {
        let bytes = BASE64
            .decode(text.trim())
            .map_err(|_| LanError::InvalidKey)?;
        let bytes: [u8; KEY_BYTES] = bytes.try_into().map_err(|_| LanError::InvalidKey)?;
        Ok(AccountKey(bytes))
    }

    /// Identificador da conta na LAN: HMAC da chave sobre o e-mail normalizado. Sem a chave,
    /// quem escuta a rede não descobre o e-mail nem correlaciona contas entre redes.
    pub fn account_fingerprint(&self, email: &str) -> String {
        let email = email.trim().to_lowercase();
        let tag = hmac_sha256(&self.0, format!("account\0{email}").as_bytes());
        hex(&tag[..16])
    }
}

/// Lê a chave de `path` ou cria uma nova, gravando-a com permissão 0600. Um arquivo existente
/// ilegível/inválido é erro (não se troca a chave de uma conta em silêncio).
pub fn load_or_create_key(path: &Path) -> Result<AccountKey> {
    match std::fs::read_to_string(path) {
        Ok(text) => return AccountKey::from_base64(&text),
        Err(e) if e.kind() == io::ErrorKind::NotFound => {}
        Err(e) => return Err(e.into()),
    }
    if let Some(parent) = path.parent() {
        std::fs::create_dir_all(parent)?;
        #[cfg(unix)]
        {
            use std::os::unix::fs::PermissionsExt;
            let _ = std::fs::set_permissions(parent, std::fs::Permissions::from_mode(0o700));
        }
    }
    let key = AccountKey::generate();
    let mut options = std::fs::OpenOptions::new();
    options.write(true).create_new(true);
    #[cfg(unix)]
    {
        use std::os::unix::fs::OpenOptionsExt;
        options.mode(0o600);
    }
    match options.open(path) {
        Ok(mut file) => {
            file.write_all(key.to_base64().as_bytes())?;
            file.sync_all()?;
            Ok(key)
        }
        Err(e) if e.kind() == io::ErrorKind::AlreadyExists => {
            let text = std::fs::read_to_string(path)?;
            AccountKey::from_base64(&text)
        }
        Err(e) => Err(e.into()),
    }
}

/// O que um dispositivo desta conta anuncia e usa para se autenticar.
#[derive(Clone)]
pub struct Identity {
    pub key: AccountKey,
    pub account: String,
    pub device_id: String,
    pub device_name: String,
}

impl fmt::Debug for Identity {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.debug_struct("Identity")
            .field("account", &self.account)
            .field("device_id", &self.device_id)
            .field("device_name", &self.device_name)
            .finish_non_exhaustive()
    }
}

impl Identity {
    pub fn new(key: AccountKey, email: &str, device_name: impl Into<String>) -> Identity {
        let account = key.account_fingerprint(email);
        let mut id = [0u8; 16];
        rand::rng().fill_bytes(&mut id);
        Identity {
            key,
            account,
            device_id: hex(&id),
            device_name: device_name.into(),
        }
    }

    /// Identidade estável nos testes (mesmo dispositivo em execuções diferentes).
    pub fn with_device_id(
        key: AccountKey,
        email: &str,
        device_id: impl Into<String>,
        device_name: impl Into<String>,
    ) -> Identity {
        Identity {
            account: key.account_fingerprint(email),
            key,
            device_id: device_id.into(),
            device_name: device_name.into(),
        }
    }
}

/// Um arquivo que este dispositivo pode oferecer aos vizinhos.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct SharedFile {
    pub id: String,
    pub size: u64,
    /// MD5 informado pelo Drive; o cliente confere o conteúdo completo contra ele.
    pub md5: String,
    /// Intervalos `[início, fim)` já presentes no cache de quem oferece (vazio: completo,
    /// para compatibilidade com um vizinho antigo).
    #[serde(default)]
    pub ranges: Vec<(u64, u64)>,
}

impl SharedFile {
    /// O arquivo tem o trecho `[start, end)` disponível para leitura?
    pub fn covers(&self, start: u64, end: u64) -> bool {
        if start >= end || end > self.size {
            return false;
        }
        if self.ranges.is_empty() {
            return true;
        }
        let mut at = start;
        for &(range_start, range_end) in &self.ranges {
            if range_start > at {
                break;
            }
            if range_end > at {
                at = range_end;
                if at >= end {
                    return true;
                }
            }
        }
        false
    }
}

/// Conteúdo que o servidor local expõe. O daemon o implementa sobre o cache da conta.
#[async_trait]
pub trait PeerContent: Send + Sync {
    fn inventory(&self) -> Vec<SharedFile>;
    async fn read(&self, id: &str, start: u64, end: u64) -> std::result::Result<Vec<u8>, String>;
}

#[derive(Debug, Serialize, Deserialize)]
struct ServerHello {
    proto: u8,
    challenge: String,
    device_id: String,
    device_name: String,
}

#[derive(Debug, Serialize, Deserialize)]
struct ClientHello {
    proto: u8,
    account: String,
    device_id: String,
    device_name: String,
    nonce: String,
    proof: String,
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(untagged)]
enum HandshakeReply {
    Accepted { proof: String },
    Rejected { error: String },
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(tag = "type", rename_all = "lowercase")]
enum Request {
    Inventory,
    Read { id: String, start: u64, end: u64 },
}

#[derive(Debug, Serialize, Deserialize)]
#[serde(tag = "type", rename_all = "lowercase")]
enum Response {
    Inventory { files: Vec<SharedFile> },
    Data { data: String },
    Error { message: String },
}

fn hmac_sha256(key: &[u8], data: &[u8]) -> [u8; 32] {
    let key = Key::new(HMAC_SHA256, key);
    let tag = hmac::sign(&key, data);
    let mut out = [0u8; 32];
    out.copy_from_slice(tag.as_ref());
    out
}

fn verify_hmac(key: &[u8], data: &[u8], expected: &[u8]) -> bool {
    let key = Key::new(HMAC_SHA256, key);
    hmac::verify(&key, data, expected).is_ok()
}

fn random_32() -> [u8; 32] {
    let mut bytes = [0u8; 32];
    rand::rng().fill_bytes(&mut bytes);
    bytes
}

fn transcript(server_challenge: &[u8], client_nonce: &[u8], account: &str) -> Vec<u8> {
    let mut out =
        Vec::with_capacity(16 + server_challenge.len() + client_nonce.len() + account.len());
    out.extend_from_slice(b"gdl-lan-v1\0");
    out.extend_from_slice(server_challenge);
    out.extend_from_slice(client_nonce);
    out.extend_from_slice(account.as_bytes());
    out
}

fn client_proof(key: &AccountKey, transcript: &[u8]) -> [u8; 32] {
    let mut data = Vec::with_capacity(7 + transcript.len());
    data.extend_from_slice(b"client\0");
    data.extend_from_slice(transcript);
    hmac_sha256(&key.0, &data)
}

fn server_proof(key: &AccountKey, transcript: &[u8]) -> [u8; 32] {
    let mut data = Vec::with_capacity(7 + transcript.len());
    data.extend_from_slice(b"server\0");
    data.extend_from_slice(transcript);
    hmac_sha256(&key.0, &data)
}

fn session_key(key: &AccountKey, transcript: &[u8]) -> [u8; 32] {
    let mut data = Vec::with_capacity(8 + transcript.len());
    data.extend_from_slice(b"session\0");
    data.extend_from_slice(transcript);
    hmac_sha256(&key.0, &data)
}

async fn write_plain<T: Serialize>(stream: &mut TcpStream, value: &T) -> Result<()> {
    let data = serde_json::to_vec(value)?;
    if data.len() > MAX_HANDSHAKE {
        return Err(LanError::Protocol("aperto de mão grande demais".into()));
    }
    stream.write_all(&(data.len() as u32).to_be_bytes()).await?;
    stream.write_all(&data).await?;
    stream.flush().await?;
    Ok(())
}

async fn read_plain<T: DeserializeOwned>(stream: &mut TcpStream) -> Result<T> {
    let len = stream.read_u32().await? as usize;
    if len > MAX_HANDSHAKE {
        return Err(LanError::Protocol("aperto de mão grande demais".into()));
    }
    let mut data = vec![0u8; len];
    stream.read_exact(&mut data).await?;
    Ok(serde_json::from_slice(&data)?)
}

struct SecureStream {
    stream: TcpStream,
    key: LessSafeKey,
    send_counter: u64,
    recv_counter: u64,
}

impl SecureStream {
    fn new(stream: TcpStream, key_bytes: [u8; 32]) -> Result<SecureStream> {
        let unbound =
            UnboundKey::new(&CHACHA20_POLY1305, &key_bytes).map_err(|_| LanError::Crypto)?;
        Ok(SecureStream {
            stream,
            key: LessSafeKey::new(unbound),
            send_counter: 0,
            recv_counter: 0,
        })
    }

    fn nonce(counter: u64) -> [u8; 12] {
        let mut nonce = [0u8; 12];
        nonce[4..].copy_from_slice(&counter.to_be_bytes());
        nonce
    }

    async fn send<T: Serialize>(&mut self, message: &T) -> Result<()> {
        let plain = serde_json::to_vec(message)?;
        if plain.len() + 16 > MAX_FRAME {
            return Err(LanError::Protocol("mensagem grande demais".into()));
        }
        let nonce = Self::nonce(self.send_counter);
        let mut sealed = plain;
        self.key
            .seal_in_place_append_tag(
                Nonce::assume_unique_for_key(nonce),
                Aad::empty(),
                &mut sealed,
            )
            .map_err(|_| LanError::Crypto)?;
        self.send_counter = self
            .send_counter
            .checked_add(1)
            .ok_or_else(|| LanError::Protocol("contador de mensagens esgotado".into()))?;
        self.stream
            .write_all(&(sealed.len() as u32).to_be_bytes())
            .await?;
        self.stream.write_all(&sealed).await?;
        self.stream.flush().await?;
        Ok(())
    }

    async fn recv<T: DeserializeOwned>(&mut self) -> Result<T> {
        let len = self.stream.read_u32().await? as usize;
        if !(16..=MAX_FRAME).contains(&len) {
            return Err(LanError::Protocol("quadro inválido".into()));
        }
        let mut sealed = vec![0u8; len];
        self.stream.read_exact(&mut sealed).await?;
        let nonce = Self::nonce(self.recv_counter);
        let plain_len = {
            let opened = self
                .key
                .open_in_place(
                    Nonce::assume_unique_for_key(nonce),
                    Aad::empty(),
                    &mut sealed,
                )
                .map_err(|_| LanError::Crypto)?;
            opened.len()
        };
        sealed.truncate(plain_len);
        self.recv_counter = self
            .recv_counter
            .checked_add(1)
            .ok_or_else(|| LanError::Protocol("contador de mensagens esgotado".into()))?;
        Ok(serde_json::from_slice(&sealed)?)
    }
}

async fn send_deny(stream: &mut TcpStream, error: &str) {
    let error = error.to_string();
    let _ = write_plain(stream, &HandshakeReply::Rejected { error }).await;
}

async fn server_handshake(mut stream: TcpStream, identity: &Identity) -> Result<SecureStream> {
    let challenge = random_32();
    write_plain(
        &mut stream,
        &ServerHello {
            proto: PROTOCOL_VERSION,
            challenge: hex(&challenge),
            device_id: identity.device_id.clone(),
            device_name: identity.device_name.clone(),
        },
    )
    .await?;
    let hello: ClientHello = read_plain(&mut stream).await?;
    let client_nonce = decode_fixed::<32>(&hello.nonce)?;
    if hello.proto != PROTOCOL_VERSION {
        send_deny(&mut stream, "protocolo").await;
        return Err(LanError::Protocol("versão do outro lado diferente".into()));
    }
    if hello.account != identity.account {
        send_deny(&mut stream, "conta").await;
        return Err(LanError::Denied);
    }
    let transcript = transcript(&challenge, &client_nonce, &identity.account);
    let received = decode_fixed::<32>(&hello.proof)?;
    let mut signed = b"client\0".to_vec();
    signed.extend_from_slice(&transcript);
    if !verify_hmac(&identity.key.0, &signed, &received) {
        send_deny(&mut stream, "chave").await;
        return Err(LanError::Denied);
    }
    let proof = server_proof(&identity.key, &transcript);
    write_plain(
        &mut stream,
        &HandshakeReply::Accepted { proof: hex(&proof) },
    )
    .await?;
    let key = session_key(&identity.key, &transcript);
    SecureStream::new(stream, key)
}

async fn client_handshake(
    mut stream: TcpStream,
    identity: &Identity,
) -> Result<(SecureStream, PeerSummary)> {
    let hello: ServerHello = read_plain(&mut stream).await?;
    if hello.proto != PROTOCOL_VERSION {
        return Err(LanError::Protocol("versão do servidor diferente".into()));
    }
    let challenge = decode_fixed::<32>(&hello.challenge)?;
    let nonce = random_32();
    let transcript = transcript(&challenge, &nonce, &identity.account);
    let proof = client_proof(&identity.key, &transcript);
    write_plain(
        &mut stream,
        &ClientHello {
            proto: PROTOCOL_VERSION,
            account: identity.account.clone(),
            device_id: identity.device_id.clone(),
            device_name: identity.device_name.clone(),
            nonce: hex(&nonce),
            proof: hex(&proof),
        },
    )
    .await?;
    let reply: HandshakeReply = read_plain(&mut stream).await?;
    match reply {
        HandshakeReply::Rejected { error } => {
            return Err(match error.as_str() {
                "conta" | "chave" => LanError::Denied,
                "protocolo" => LanError::Protocol("versão recusada".into()),
                _ => LanError::Remote(error),
            });
        }
        HandshakeReply::Accepted { proof } => {
            let received = decode_fixed::<32>(&proof)?;
            let mut signed = b"server\0".to_vec();
            signed.extend_from_slice(&transcript);
            if !verify_hmac(&identity.key.0, &signed, &received) {
                return Err(LanError::Denied);
            }
        }
    }
    let key = session_key(&identity.key, &transcript);
    Ok((
        SecureStream::new(stream, key)?,
        PeerSummary {
            account: identity.account.clone(),
            device_id: hello.device_id,
            device_name: hello.device_name,
        },
    ))
}

fn decode_fixed<const N: usize>(text: &str) -> Result<[u8; N]> {
    let bytes = from_hex(text).ok_or_else(|| LanError::Protocol("hexadecimal inválido".into()))?;
    if bytes.len() != N {
        return Err(LanError::Protocol("tamanho inesperado".into()));
    }
    let mut out = [0u8; N];
    out.copy_from_slice(&bytes);
    Ok(out)
}

fn from_hex(text: &str) -> Option<Vec<u8>> {
    if !text.len().is_multiple_of(2) {
        return None;
    }
    let digit = |b: u8| match b {
        b'0'..=b'9' => Some(b - b'0'),
        b'a'..=b'f' => Some(b - b'a' + 10),
        b'A'..=b'F' => Some(b - b'A' + 10),
        _ => None,
    };
    let bytes = text.as_bytes();
    let mut out = Vec::with_capacity(bytes.len() / 2);
    for pair in bytes.as_chunks::<2>().0 {
        out.push((digit(pair[0])? << 4) | digit(pair[1])?);
    }
    Some(out)
}

/// Quem atendeu do outro lado (identificado pelo aparelho que abriu a conexão).
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct PeerSummary {
    pub account: String,
    pub device_id: String,
    pub device_name: String,
}

/// Servidor local de inventário e trechos já guardados no cache.
pub struct PeerServer {
    listener: TcpListener,
    identity: Identity,
    content: Arc<dyn PeerContent>,
    timeout: Duration,
}

impl PeerServer {
    pub async fn bind(identity: Identity, content: Arc<dyn PeerContent>) -> Result<PeerServer> {
        PeerServer::bind_on(identity, content, "0.0.0.0:0".parse().unwrap()).await
    }

    pub async fn bind_on(
        identity: Identity,
        content: Arc<dyn PeerContent>,
        addr: SocketAddr,
    ) -> Result<PeerServer> {
        let listener = TcpListener::bind(addr).await?;
        Ok(PeerServer {
            listener,
            identity,
            content,
            timeout: Duration::from_secs(30),
        })
    }

    pub fn local_addr(&self) -> io::Result<SocketAddr> {
        self.listener.local_addr()
    }

    pub async fn run(self, shutdown: CancellationToken) -> Result<()> {
        loop {
            tokio::select! {
                () = shutdown.cancelled() => break,
                accepted = self.listener.accept() => {
                    let (stream, _) = accepted?;
                    let identity = self.identity.clone();
                    let content = self.content.clone();
                    let timeout = self.timeout;
                    tokio::spawn(async move {
                        if let Err(e) = handle_connection(stream, identity, content, timeout).await {
                            tracing::debug!(erro = %e, "conexão de vizinho encerrada");
                        }
                    });
                }
            }
        }
        Ok(())
    }
}

async fn handle_connection(
    stream: TcpStream,
    identity: Identity,
    content: Arc<dyn PeerContent>,
    timeout: Duration,
) -> Result<()> {
    let _ = stream.set_nodelay(true);
    let mut secure = tokio::time::timeout(HANDSHAKE_TIMEOUT, server_handshake(stream, &identity))
        .await
        .map_err(|_| LanError::Timeout)??;
    loop {
        let request = match tokio::time::timeout(timeout, secure.recv::<Request>()).await {
            Ok(Ok(request)) => request,
            Ok(Err(LanError::Io(e))) if e.kind() == io::ErrorKind::UnexpectedEof => break,
            Ok(Err(e)) => return Err(e),
            Err(_) => return Err(LanError::Timeout),
        };
        let response = match request {
            Request::Inventory => Response::Inventory {
                files: content.inventory(),
            },
            Request::Read { id, start, end } => {
                match check_read(&content.inventory(), &id, start, end) {
                    Ok(()) => match content.read(&id, start, end).await {
                        Ok(bytes) => Response::Data {
                            data: BASE64.encode(bytes),
                        },
                        Err(message) => Response::Error { message },
                    },
                    Err(message) => Response::Error { message },
                }
            }
        };
        secure.send(&response).await?;
    }
    Ok(())
}

fn check_read(
    inventory: &[SharedFile],
    id: &str,
    start: u64,
    end: u64,
) -> std::result::Result<(), String> {
    if start >= end || end - start > MAX_READ {
        return Err("trecho inválido".into());
    }
    let file = inventory
        .iter()
        .find(|file| file.id == id)
        .ok_or_else(|| "arquivo não oferecido".to_string())?;
    if end > file.size {
        return Err("trecho fora do arquivo".into());
    }
    if !file.covers(start, end) {
        return Err("trecho não disponível".into());
    }
    Ok(())
}

/// Sessão com um vizinho: inventário e leitura de trechos pelo canal autenticado.
pub struct PeerSession {
    secure: SecureStream,
    remote: PeerSummary,
    timeout: Duration,
}

impl PeerSession {
    pub async fn connect(identity: &Identity, addr: SocketAddr) -> Result<PeerSession> {
        let stream = tokio::time::timeout(HANDSHAKE_TIMEOUT, TcpStream::connect(addr))
            .await
            .map_err(|_| LanError::Timeout)??;
        let _ = stream.set_nodelay(true);
        let (secure, remote) =
            tokio::time::timeout(HANDSHAKE_TIMEOUT, client_handshake(stream, identity))
                .await
                .map_err(|_| LanError::Timeout)??;
        Ok(PeerSession {
            secure,
            remote,
            timeout: Duration::from_secs(30),
        })
    }

    pub fn remote(&self) -> &PeerSummary {
        &self.remote
    }

    pub async fn inventory(&mut self) -> Result<Vec<SharedFile>> {
        self.secure.send(&Request::Inventory).await?;
        let response: Response = tokio::time::timeout(self.timeout, self.secure.recv())
            .await
            .map_err(|_| LanError::Timeout)??;
        match response {
            Response::Inventory { files } => Ok(files),
            Response::Error { message } => Err(LanError::Remote(message)),
            Response::Data { .. } => Err(LanError::Protocol("resposta inesperada".into())),
        }
    }

    pub async fn read(&mut self, id: &str, start: u64, end: u64) -> Result<Vec<u8>> {
        if start >= end || end - start > MAX_READ {
            return Err(LanError::InvalidRange);
        }
        self.secure
            .send(&Request::Read {
                id: id.to_string(),
                start,
                end,
            })
            .await?;
        let response: Response = tokio::time::timeout(self.timeout, self.secure.recv())
            .await
            .map_err(|_| LanError::Timeout)??;
        match response {
            Response::Data { data } => {
                let bytes = BASE64
                    .decode(data)
                    .map_err(|_| LanError::Protocol("conteúdo em base64 inválido".into()))?;
                if bytes.len() as u64 != end - start {
                    return Err(LanError::Protocol("tamanho do trecho diferente".into()));
                }
                Ok(bytes)
            }
            Response::Error { message } if message.contains("não oferecido") => {
                Err(LanError::NotFound)
            }
            Response::Error { message } if message.contains("trecho") => {
                Err(LanError::InvalidRange)
            }
            Response::Error { message } => Err(LanError::Remote(message)),
            Response::Inventory { .. } => Err(LanError::Protocol("resposta inesperada".into())),
        }
    }
}

const ANNOUNCE_MAGIC: &[u8] = b"GDL-LAN1 ";

/// Anúncio periódico de um vizinho na LAN. Não leva e-mail nem nomes de arquivo.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Announce {
    pub proto: u8,
    pub account: String,
    pub device_id: String,
    pub device_name: String,
    pub port: u16,
}

impl Announce {
    pub fn new(identity: &Identity, port: u16) -> Announce {
        Announce {
            proto: PROTOCOL_VERSION,
            account: identity.account.clone(),
            device_id: identity.device_id.clone(),
            device_name: identity.device_name.clone(),
            port,
        }
    }

    pub fn encode(&self) -> Vec<u8> {
        let mut out = ANNOUNCE_MAGIC.to_vec();
        out.extend_from_slice(&serde_json::to_vec(self).unwrap_or_default());
        out
    }

    pub fn decode(bytes: &[u8]) -> Option<Announce> {
        let json = bytes.strip_prefix(ANNOUNCE_MAGIC)?;
        let announce: Announce = serde_json::from_slice(json).ok()?;
        (announce.proto == PROTOCOL_VERSION
            && !announce.account.is_empty()
            && !announce.device_id.is_empty()
            && announce.port != 0)
            .then_some(announce)
    }
}

/// Socket UDP de descoberta (reutiliza a porta para mais de um app/serviço local).
pub fn discovery_socket(port: u16) -> io::Result<UdpSocket> {
    let socket = socket2::Socket::new(
        socket2::Domain::IPV4,
        socket2::Type::DGRAM,
        Some(socket2::Protocol::UDP),
    )?;
    socket.set_reuse_address(true)?;
    #[cfg(target_os = "linux")]
    socket.set_reuse_port(true)?;
    socket.set_broadcast(true)?;
    socket.set_nonblocking(true)?;
    socket.bind(&SocketAddr::from(([0, 0, 0, 0], port)).into())?;
    UdpSocket::from_std(socket.into())
}

pub async fn send_announce(
    socket: &UdpSocket,
    identity: &Identity,
    port: u16,
    target: SocketAddr,
) -> io::Result<()> {
    let bytes = Announce::new(identity, port).encode();
    socket.send_to(&bytes, target).await.map(|_| ())
}

pub async fn recv_announce(socket: &UdpSocket) -> io::Result<(Announce, SocketAddr)> {
    let mut buf = [0u8; 2048];
    loop {
        let (len, addr) = socket.recv_from(&mut buf).await?;
        if let Some(announce) = Announce::decode(&buf[..len]) {
            return Ok((announce, addr));
        }
    }
}

/// Vizinhos descobertos na mesma conta, com expiração por silêncio.
pub struct PeerTable {
    own_id: String,
    account: String,
    ttl_ms: i64,
    peers: HashMap<String, (Announce, SocketAddr, i64)>,
}

impl PeerTable {
    pub fn new(identity: &Identity, ttl_ms: i64) -> PeerTable {
        PeerTable {
            own_id: identity.device_id.clone(),
            account: identity.account.clone(),
            ttl_ms,
            peers: HashMap::new(),
        }
    }

    /// Registra ou renova um anúncio; ignora o próprio aparelho, outra conta e versões
    /// desconhecidas. Verdadeiro se o vizinho entrou ou mudou de endereço/porta.
    pub fn observe(&mut self, announce: Announce, addr: SocketAddr, now_ms: i64) -> bool {
        if announce.proto != PROTOCOL_VERSION
            || announce.account != self.account
            || announce.device_id == self.own_id
        {
            return false;
        }
        let changed = self
            .peers
            .get(&announce.device_id)
            .is_none_or(|(old, old_addr, _)| {
                old.port != announce.port
                    || *old_addr != addr
                    || old.device_name != announce.device_name
            });
        self.peers
            .insert(announce.device_id.clone(), (announce, addr, now_ms));
        changed
    }

    pub fn expire(&mut self, now_ms: i64) {
        self.peers
            .retain(|_, (_, _, seen)| now_ms.saturating_sub(*seen) <= self.ttl_ms);
    }

    pub fn peers(&self, now_ms: i64) -> Vec<(Announce, SocketAddr)> {
        let mut out: Vec<_> = self
            .peers
            .values()
            .filter(|(_, _, seen)| now_ms.saturating_sub(*seen) <= self.ttl_ms)
            .map(|(announce, addr, _)| (announce.clone(), *addr))
            .collect();
        out.sort_by(|a, b| a.0.device_id.cmp(&b.0.device_id));
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::collections::HashMap;
    use std::sync::Arc;

    struct MemoryContent {
        files: HashMap<String, (SharedFile, Vec<u8>)>,
    }

    impl MemoryContent {
        fn new(file: SharedFile, bytes: Vec<u8>) -> MemoryContent {
            MemoryContent {
                files: HashMap::from([(file.id.clone(), (file, bytes))]),
            }
        }
    }

    #[async_trait]
    impl PeerContent for MemoryContent {
        fn inventory(&self) -> Vec<SharedFile> {
            let mut files: Vec<_> = self.files.values().map(|(f, _)| f.clone()).collect();
            files.sort_by(|a, b| a.id.cmp(&b.id));
            files
        }

        async fn read(
            &self,
            id: &str,
            start: u64,
            end: u64,
        ) -> std::result::Result<Vec<u8>, String> {
            let (file, bytes) = self.files.get(id).ok_or("arquivo não oferecido")?;
            if start >= end || end > file.size {
                return Err("trecho fora do arquivo".into());
            }
            Ok(bytes[start as usize..end as usize].to_vec())
        }
    }

    fn sample_file(bytes: &[u8]) -> SharedFile {
        let digest = ring::digest::digest(&ring::digest::SHA256, bytes);
        SharedFile {
            id: "arquivo-1".into(),
            size: bytes.len() as u64,
            md5: hex(&digest.as_ref()[..16]),
            ranges: vec![(0, bytes.len() as u64)],
        }
    }

    fn identity(key: &AccountKey, device: &str) -> Identity {
        Identity::with_device_id(
            key.clone(),
            "ana@example.com",
            device,
            format!("PC {device}"),
        )
    }

    #[test]
    fn key_round_trip_and_account_fingerprint() {
        let key = AccountKey::generate();
        assert_eq!(AccountKey::from_base64(&key.to_base64()).unwrap(), key);
        assert!(AccountKey::from_base64("curta").is_err());
        assert_eq!(
            key.account_fingerprint("Ana@Example.com "),
            key.account_fingerprint("ana@example.com")
        );
        assert_ne!(
            key.account_fingerprint("ana@example.com"),
            key.account_fingerprint("bia@example.com")
        );
        let other = AccountKey::generate();
        assert_ne!(
            key.account_fingerprint("ana@example.com"),
            other.account_fingerprint("ana@example.com")
        );
        assert_eq!(format!("{key:?}"), "AccountKey(<redigida>)");
    }

    #[tokio::test]
    async fn server_authenticates_inventory_and_reads_encrypted_ranges() {
        let key = AccountKey::generate();
        let server_id = identity(&key, "servidor");
        let client_id = identity(&key, "cliente");
        let bytes = b"conteudo de teste para a rede local".to_vec();
        let file = sample_file(&bytes);
        let content = Arc::new(MemoryContent::new(file.clone(), bytes.clone()));
        let server = PeerServer::bind(server_id, content).await.unwrap();
        let addr = server.local_addr().unwrap();
        let stop = CancellationToken::new();
        let running = tokio::spawn(server.run(stop.clone()));

        let mut session = PeerSession::connect(&client_id, addr).await.unwrap();
        assert_eq!(session.inventory().await.unwrap(), [file]);
        let part = session.read("arquivo-1", 5, 13).await.unwrap();
        assert_eq!(part, bytes[5..13]);
        assert!(matches!(
            session.read("outro", 0, 1).await,
            Err(LanError::NotFound)
        ));
        assert!(matches!(
            session.read("arquivo-1", 0, 10_000).await,
            Err(LanError::InvalidRange)
        ));
        assert!(matches!(
            session.read("arquivo-1", 2, 2).await,
            Err(LanError::InvalidRange)
        ));
        assert!(matches!(
            session.read("arquivo-1", 0, MAX_READ + 1).await,
            Err(LanError::InvalidRange)
        ));
        drop(session);
        stop.cancel();
        running.await.unwrap().unwrap();
    }

    #[tokio::test]
    async fn wrong_key_or_account_is_denied() {
        let key = AccountKey::generate();
        let server_id = identity(&key, "servidor");
        let bytes = b"segredo".to_vec();
        let content = Arc::new(MemoryContent::new(sample_file(&bytes), bytes));
        let server = PeerServer::bind(server_id, content).await.unwrap();
        let addr = server.local_addr().unwrap();
        let stop = CancellationToken::new();
        let running = tokio::spawn(server.run(stop.clone()));

        let wrong_key = identity(&AccountKey::generate(), "cliente");
        assert!(matches!(
            PeerSession::connect(&wrong_key, addr).await,
            Err(LanError::Denied)
        ));
        let other_account =
            Identity::with_device_id(key.clone(), "bia@example.com", "cliente", "PC");
        assert!(matches!(
            PeerSession::connect(&other_account, addr).await,
            Err(LanError::Denied)
        ));

        let right = identity(&key, "cliente-certo");
        let mut session = PeerSession::connect(&right, addr).await.unwrap();
        assert_eq!(session.remote().device_id, "servidor");
        assert_eq!(session.inventory().await.unwrap().len(), 1);

        stop.cancel();
        running.await.unwrap().unwrap();
    }

    #[test]
    fn key_file_is_created_private_and_reloaded() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("lan/key");
        let first = load_or_create_key(&path).unwrap();
        let second = load_or_create_key(&path).unwrap();
        assert_eq!(first, second);
        #[cfg(unix)]
        {
            use std::os::unix::fs::PermissionsExt;
            let mode = std::fs::metadata(&path).unwrap().permissions().mode() & 0o777;
            assert_eq!(mode, 0o600);
        }
        std::fs::write(&path, "nao-e-base64").unwrap();
        assert!(matches!(
            load_or_create_key(&path),
            Err(LanError::InvalidKey)
        ));
    }

    #[tokio::test]
    async fn partial_file_offers_only_the_cached_ranges() {
        let key = AccountKey::generate();
        let server_id = identity(&key, "servidor");
        let client_id = identity(&key, "cliente");
        let bytes = b"0123456789".to_vec();
        let mut file = sample_file(&bytes);
        file.ranges = vec![(0, 5), (7, 11 - 1)];
        let content = Arc::new(MemoryContent::new(file.clone(), bytes.clone()));
        let server = PeerServer::bind(server_id, content).await.unwrap();
        let addr = server.local_addr().unwrap();
        let stop = CancellationToken::new();
        let running = tokio::spawn(server.run(stop.clone()));

        let mut session = PeerSession::connect(&client_id, addr).await.unwrap();
        let inventory = session.inventory().await.unwrap();
        assert_eq!(inventory[0].ranges, [(0, 5), (7, 10)]);
        assert!(inventory[0].covers(0, 5));
        assert!(inventory[0].covers(3, 5));
        assert!(!inventory[0].covers(3, 8));
        assert!(inventory[0].covers(8, 10));
        assert!(!inventory[0].covers(5, 7));
        assert_eq!(session.read("arquivo-1", 2, 5).await.unwrap(), b"234");
        assert!(matches!(
            session.read("arquivo-1", 5, 7).await,
            Err(LanError::InvalidRange)
        ));
        stop.cancel();
        running.await.unwrap().unwrap();
    }

    #[test]
    fn discovery_announcements_and_table_filter_expire() {
        let key = AccountKey::generate();
        let own = identity(&key, "eu");
        let other = identity(&key, "outro");
        let stranger = identity(&AccountKey::generate(), "estranho");
        let announce = Announce::new(&other, 4444);
        let bytes = announce.encode();
        assert_eq!(Announce::decode(&bytes), Some(announce.clone()));
        assert!(Announce::decode(b"lixo").is_none());
        assert!(Announce::decode(b"GDL-LAN1 {").is_none());

        let mut table = PeerTable::new(&own, 1000);
        let addr: SocketAddr = "192.168.0.2:39847".parse().unwrap();
        assert!(table.observe(announce.clone(), addr, 100));
        assert!(
            !table.observe(announce.clone(), addr, 200),
            "renovar não muda"
        );
        assert!(!table.observe(Announce::new(&own, 4444), addr, 100));
        assert!(!table.observe(Announce::new(&stranger, 4444), addr, 100));
        let mut bad_version = announce.clone();
        bad_version.proto = 99;
        assert!(!table.observe(bad_version, addr, 100));
        assert_eq!(table.peers(900), [(announce.clone(), addr)]);
        assert!(table.peers(1201).is_empty(), "expirou");
        table.observe(announce.clone(), addr, 2000);
        table.expire(3000);
        assert_eq!(table.peers(3000), [(announce, addr)]);
        table.expire(3001);
        assert!(table.peers(3001).is_empty());
    }

    #[tokio::test]
    async fn discovery_datagram_goes_and_comes() {
        let key = AccountKey::generate();
        let id = identity(&key, "descoberta");
        let receiver = discovery_socket(0).unwrap();
        let sender = discovery_socket(0).unwrap();
        let target = receiver.local_addr().unwrap();
        send_announce(&sender, &id, 5555, target).await.unwrap();
        let (announce, _) = recv_announce(&receiver).await.unwrap();
        assert_eq!(announce.device_id, id.device_id);
        assert_eq!(announce.port, 5555);
        assert_eq!(announce.account, id.account);
    }

    /// Teste sintético: `covers` confere contra a união ingênua de intervalos em casos aleatórios.
    #[test]
    fn random_ranges_cover_matches_reference() {
        let mut state = 0x1234_5678_9abc_def0u64;
        let mut next = move || {
            state = state
                .wrapping_mul(2862933555777941757)
                .wrapping_add(3037000493);
            (state >> 32) as u32
        };
        for _ in 0..300 {
            let size = (next() % 500) as u64;
            let mut ranges = Vec::new();
            let mut at = (next() % 10) as u64;
            while at < size {
                let end = (at + 1 + (next() % 30) as u64).min(size);
                ranges.push((at, end));
                at = end + 1 + (next() % 8) as u64;
            }
            let file = SharedFile {
                id: "f".into(),
                size,
                md5: "m".into(),
                ranges: ranges.clone(),
            };
            for _ in 0..50 {
                let start = (next() % (size as u32 + 10)) as u64;
                let length = 1 + (next() % 40) as u64;
                let end = start + length;
                let mut expected = false;
                if end <= size {
                    let mut covered = start;
                    for &(rs, re) in &ranges {
                        if rs > covered {
                            break;
                        }
                        if re > covered {
                            covered = re;
                            if covered >= end {
                                break;
                            }
                        }
                    }
                    expected = covered >= end;
                }
                assert_eq!(
                    file.covers(start, end),
                    expected,
                    "size={size} ranges={ranges:?} [{start},{end})"
                );
            }
        }
    }

    /// Teste sintético: bytes aleatórios no anúncio de descoberta não derrubam o parser.
    #[test]
    fn random_announce_bytes_never_panic() {
        let mut state = 0xdead_beef_cafe_babeu64;
        for _ in 0..2000 {
            state = state.wrapping_mul(6364136223846793005).wrapping_add(1);
            let len = (state % 128) as usize;
            let mut bytes = ANNOUNCE_MAGIC.to_vec();
            if state & 1 == 0 {
                bytes.clear();
            }
            let mut rest = state;
            for _ in 0..len {
                rest = rest.wrapping_mul(1103515245).wrapping_add(12345);
                bytes.push((rest >> 16) as u8);
            }
            let _ = Announce::decode(&bytes);
        }
    }

    /// Teste sintético: aperto de mão truncado/lixo não derruba nem trava o servidor; um cliente
    /// válido continua sendo atendido depois.
    #[tokio::test]
    async fn malformed_handshakes_do_not_break_the_server() {
        use tokio::io::AsyncWriteExt;

        let key = AccountKey::generate();
        let server_id = identity(&key, "servidor");
        let client_id = identity(&key, "cliente");
        let bytes = b"conteudo".to_vec();
        let file = sample_file(&bytes);
        let content = Arc::new(MemoryContent::new(file.clone(), bytes));
        let server = PeerServer::bind(server_id, content).await.unwrap();
        let addr = server.local_addr().unwrap();
        let stop = CancellationToken::new();
        let running = tokio::spawn(server.run(stop.clone()));

        for (i, payload) in [
            vec![0xff; 4],
            vec![0, 0, 0, 100],
            vec![0, 0, 0, 3, 1, 2, 3],
            b"GDL-LAN1 lixo".to_vec(),
        ]
        .into_iter()
        .enumerate()
        {
            let mut raw = tokio::net::TcpStream::connect(addr).await.unwrap();
            let _ = raw.write_all(&payload).await;
            if i % 2 == 0 {
                let _ = raw.shutdown().await;
            }
        }
        tokio::time::sleep(Duration::from_millis(50)).await;

        let mut session = PeerSession::connect(&client_id, addr).await.unwrap();
        assert_eq!(session.inventory().await.unwrap(), [file]);
        stop.cancel();
        running.await.unwrap().unwrap();
    }
}
