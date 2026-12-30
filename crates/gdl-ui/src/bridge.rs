//! A ponte entre as telas e o serviço: um comando só (`call`) com uma tabela fixa de métodos do
//! `ServiceProxy` (o argumento `account` é opcional: sem ele vale a primeira conta), e os sinais
//! do serviço virando eventos. As telas nunca falam com o Google.

use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};
use std::time::Duration;

use futures_util::stream::{BoxStream, StreamExt, select_all};
use gdl_common::i18n::I18n;
use gdl_ipc::{ServiceError, ServiceProxy, nobody_there, service_lost};
use serde::Serialize;
use serde_json::{Value, json};
use zbus::Connection;

/// De quanto em quanto tempo procurar o serviço quando ele some.
pub const RECONNECT: Duration = Duration::from_secs(2);

/// O erro que a tela recebe: `name` é o nome curto do erro do serviço (`NotLoggedIn`), ou
/// `Unavailable` (serviço fora do ar), `UnknownMethod` e `InvalidArgs` (da própria ponte).
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct UiError {
    pub name: String,
    pub message: String,
}

impl UiError {
    fn new(name: &str, message: impl Into<String>) -> UiError {
        UiError {
            name: name.into(),
            message: message.into(),
        }
    }
}

/// Quem recebe os eventos (nome e conteúdo): na janela, o `emit` do Tauri.
pub type Emit = Arc<dyn Fn(&'static str, Value) + Send + Sync>;

pub struct Bridge {
    service: ServiceProxy<'static>,
    i18n: I18n,
    up: AtomicBool,
    /// O serviço voltou depois de uma queda e o relógio de `watch` ainda não tratou a volta
    /// (qualquer chamada pode trazê-lo de volta, pela ativação do D-Bus).
    returned: AtomicBool,
}

/// Os argumentos da chamada, um objeto JSON com os nomes dos parâmetros.
struct Args<'a>(&'a Value);

impl<'a> Args<'a> {
    fn get(&self, key: &str) -> Result<&'a Value, UiError> {
        self.0
            .get(key)
            .ok_or_else(|| UiError::new("InvalidArgs", format!("falta o argumento {key}")))
    }

    fn str(&self, key: &str) -> Result<&'a str, UiError> {
        self.get(key)?.as_str().ok_or_else(|| wrong(key))
    }

    /// A conta (e-mail) da chamada; sem ela, a primeira.
    fn account(&self) -> &'a str {
        self.str_or_empty("account")
    }

    /// O texto de `key`, ou vazio se não veio.
    fn str_or_empty(&self, key: &str) -> &'a str {
        self.0.get(key).and_then(Value::as_str).unwrap_or("")
    }

    fn u64(&self, key: &str) -> Result<u64, UiError> {
        self.get(key)?.as_u64().ok_or_else(|| wrong(key))
    }

    fn i64(&self, key: &str) -> Result<i64, UiError> {
        self.get(key)?.as_i64().ok_or_else(|| wrong(key))
    }

    fn bool(&self, key: &str) -> Result<bool, UiError> {
        self.get(key)?.as_bool().ok_or_else(|| wrong(key))
    }

    /// `["a", "b", …]`.
    fn strs(&self, key: &str) -> Result<Vec<&'a str>, UiError> {
        self.get(key)?
            .as_array()
            .and_then(|list| list.iter().map(Value::as_str).collect())
            .ok_or_else(|| wrong(key))
    }

    /// `[[chave, valor], …]`.
    fn pairs(&self, key: &str) -> Result<Vec<(&'a str, &'a str)>, UiError> {
        fn pair(v: &Value) -> Option<(&str, &str)> {
            match v.as_array()?.as_slice() {
                [k, v] => k.as_str().zip(v.as_str()),
                _ => None,
            }
        }
        self.get(key)?
            .as_array()
            .and_then(|list| list.iter().map(pair).collect())
            .ok_or_else(|| wrong(key))
    }
}

fn wrong(key: &str) -> UiError {
    UiError::new("InvalidArgs", format!("argumento {key} com tipo errado"))
}

impl Bridge {
    pub async fn new(conn: &Connection) -> zbus::Result<Bridge> {
        // Sem a releitura, a janela mostra "o serviço não está respondendo" (o aviso já cobre a falha).
        let _ = gdl_ipc::ensure_activatable(conn).await;
        Ok(Bridge {
            service: ServiceProxy::new(conn).await?,
            i18n: I18n::from_env(),
            up: AtomicBool::new(true),
            returned: AtomicBool::new(false),
        })
    }

    /// O barramento de sessão (o mesmo do serviço), para os portais.
    pub fn connection(&self) -> &Connection {
        self.service.inner().connection()
    }

    /// Os textos usados pela ponte (erros e títulos); compartilhado com quem clonou o `I18n`.
    pub fn i18n(&self) -> &I18n {
        &self.i18n
    }

    /// Troca o idioma dos erros da ponte e devolve o idioma realmente carregado.
    pub fn reload_language(&self, locale: &str, paths: &gdl_common::paths::Paths) -> String {
        self.i18n.set_locale(paths, locale)
    }

    /// Troca os textos da ponte pelos que vieram do serviço.
    pub fn set_locale_strings(&self, strings: &gdl_ipc::LocaleStrings) {
        self.i18n
            .set_sources(&strings.locale, &strings.main, &strings.brand);
    }

    /// O serviço respondeu na última tentativa.
    pub fn is_up(&self) -> bool {
        self.up.load(Ordering::Relaxed)
    }

    /// Chama `method` (o nome do método no `ServiceProxy`) com `args` e devolve a resposta em
    /// JSON.
    pub async fn call(&self, method: &str, args: Value) -> Result<Value, UiError> {
        let a = Args(&args);
        let s = &self.service;
        // Espera a resposta do serviço e a passa para JSON.
        macro_rules! j {
            ($call:expr) => {
                to_json($call.await)
            };
        }
        let reply = match method {
            // Sem Client ID, o serviço usa o da primeira conta; sem `expected`, o login é de uma conta
            // nova.
            "begin_login" => j!(s.begin_login(
                a.str_or_empty("client_id"),
                a.str_or_empty("client_secret"),
                a.str_or_empty("expected")
            )),
            "status" => j!(s.status(a.account())),
            "account_info" => j!(s.account_info(a.account())),
            "storage_overview" => j!(s.storage_overview(a.account())),
            "trash_list" => j!(s.trash_list(a.account())),
            "storage_heavy" => j!(s.storage_heavy(a.account())),
            "storage_preview" => j!(s.storage_preview(a.account(), a.str("item_id")?)),
            "trash_restore" => j!(s.trash_restore(a.account(), a.str("item_id")?)),
            "trash_delete" => j!(s.trash_delete(a.account(), a.str("item_id")?)),
            "empty_trash" => j!(s.empty_trash(a.account())),
            "activity" => j!(s.activity(a.account())),
            "history" => j!(s.history(a.account())),
            "errors" => j!(s.errors(a.account())),
            "notifications" => j!(s.notifications()),
            "mark_notifications_read" => j!(s.mark_notifications_read()),
            "dismiss_notification" => j!(s.dismiss_notification(a.u64("id")?)),
            "invoke_notification_action" => {
                j!(s.invoke_notification_action(a.u64("id")?, a.str("key")?))
            }
            "notification_settings" => j!(s.notification_settings()),
            "set_notification_enabled" => {
                j!(s.set_notification_enabled(a.str("kind")?, a.bool("enabled")?))
            }
            "retry" => j!(s.retry(a.account(), a.str("item_id")?)),
            "cancel_upload" => j!(s.cancel_upload(a.account(), a.str("item_id")?)),
            "pin" => j!(s.pin(a.str("path")?)),
            "unpin" => j!(s.unpin(a.str("path")?)),
            "pause" => j!(s.pause()),
            "resume" => j!(s.resume()),
            "recognize_activity" => j!(s.recognize_activity(a.account())),
            "allow_sync" => j!(s.allow_sync(a.account())),
            "suspicious_activity" => j!(s.suspicious_activity(a.account())),
            "list_lost_and_found" => j!(s.list_lost_and_found(a.account())),
            "offline_summary" => j!(s.offline_summary(a.account())),
            "offline_items" => j!(s.offline_items(a.account(), a.str("folder_id")?)),
            "unpin_item" => j!(s.unpin_item(a.account(), a.str("item_id")?)),
            "clear_cache" => j!(s.clear_cache(a.account())),
            "clear_offline_files" => j!(s.clear_offline_files(a.account())),
            "search" => j!(s.search(a.account(), a.str("query")?)),
            "recent_items" => j!(s.recent_items(a.account())),
            "open_item" => j!(s.open_item(a.account(), a.str("item_id")?, a.str("target")?)),
            "open_history_folder" => {
                j!(s.open_history_folder(a.account(), a.str_or_empty("item_id"), a.str("path")?))
            }
            "web_link" => j!(s.web_link(a.account(), a.str("item_id")?)),
            "shared_with_me" => j!(s.shared_with_me(a.account())),
            "add_shortcut" => {
                j!(s.add_shortcut(a.account(), a.str("item_id")?, a.str_or_empty("folder_id")))
            }
            "folders" => j!(s.folders(a.account(), a.str_or_empty("parent_id"))),
            "cloud_roots" => j!(s.cloud_roots(a.account())),
            "cloud_list" => j!(s.cloud_list(a.account(), a.str_or_empty("folder_id"))),
            "cloud_refresh" => j!(s.cloud_refresh(a.account(), a.str_or_empty("folder_id"))),
            "cloud_entries" => j!(s.cloud_entries(a.account(), &a.strs("ids")?)),
            "cloud_create" => {
                j!(s.cloud_create(a.account(), a.str_or_empty("parent_id"), a.str("kind")?))
            }
            "cloud_trash" => j!(s.cloud_trash(a.account(), a.str("item_id")?)),
            "cloud_open" => j!(s.cloud_open(a.account(), a.str("item_id")?)),
            "cloud_link" => j!(s.cloud_link(a.account(), a.str("item_id")?)),
            "sharing" => j!(s.sharing(a.account(), a.str("item_id")?)),
            "share_add" => j!(s.share_add(
                a.account(),
                a.str("item_id")?,
                &a.strs("emails")?,
                a.str("role")?,
                a.bool("notify")?,
                a.str("message")?
            )),
            "share_set_role" => {
                j!(s.share_set_role(
                    a.account(),
                    a.str("item_id")?,
                    a.str("permission_id")?,
                    a.str("role")?
                ))
            }
            "share_set_general" => {
                j!(s.share_set_general(
                    a.account(),
                    a.str("item_id")?,
                    a.str("kind")?,
                    a.str("role")?
                ))
            }
            "shared_drives" => j!(s.shared_drives(a.account())),
            "set_shared_drives" => j!(s.set_shared_drives(a.account(), &a.strs("enabled")?)),
            "create_shared_drive" => j!(s.create_shared_drive(a.account(), a.str("name")?)),
            "local_folders" => j!(s.local_folders()),
            "check_local_folder" => j!(s.check_local_folder(a.account(), a.str("path")?)),
            "add_local_folder" => {
                j!(s.add_local_folder(a.account(), a.str("path")?, a.bool("merge")?))
            }
            "add_sync_folder" => j!(s.add_sync_folder(
                a.account(),
                a.str("path")?,
                a.str("remote_id")?,
                a.str("direction")?,
                a.bool("merge")?
            )),
            "set_folder_direction" => {
                j!(s.set_folder_direction(a.account(), a.i64("id")?, a.str("direction")?))
            }
            "set_folder_delete_policy" => {
                j!(s.set_folder_delete_policy(a.account(), a.i64("id")?, a.str("policy")?))
            }
            "pause_folder" => j!(s.pause_folder(a.account(), a.i64("id")?)),
            "resume_folder" => j!(s.resume_folder(a.account(), a.i64("id")?)),
            "lan_status" => j!(s.lan_status()),
            "regenerate_lan_key" => j!(s.regenerate_lan_key()),
            "remove_local_folder" => j!(s.remove_local_folder(a.account(), a.i64("id")?)),
            "relocate_local_folder" => {
                j!(s.relocate_local_folder(a.account(), a.i64("id")?, a.str("path")?))
            }
            "confirm_folder_deletes" => j!(s.confirm_folder_deletes(a.account(), a.i64("id")?)),
            "devices" => j!(s.devices()),
            "backup_device" => j!(s.backup_device(a.str("id")?, a.bool("remember")?)),
            "ignore_device" => j!(s.ignore_device(a.str("id")?)),
            "forget_device" => j!(s.forget_device(a.str("id")?)),
            "mirror" => j!(s.mirror(a.account())),
            "mirror_check" => j!(s.mirror_check(a.account(), a.str("path")?)),
            "set_mirror" => j!(s.set_mirror(a.account(), a.str("path")?)),
            "set_stream" => j!(s.set_stream(a.account(), a.bool("remove_old")?)),
            "set_mount_point" => j!(s.set_mount_point(a.account(), a.str("path")?)),
            "versions" => j!(s.versions(a.account(), a.str("item_id")?)),
            "version_download" => {
                j!(s.version_download(a.account(), a.str("item_id")?, a.str("version_id")?))
            }
            "version_restore" => {
                j!(s.version_restore(a.account(), a.str("item_id")?, a.str("version_id")?))
            }
            "version_keep" => {
                j!(s.version_keep(
                    a.account(),
                    a.str("item_id")?,
                    a.str("version_id")?,
                    a.bool("keep")?
                ))
            }
            "logout" => j!(s.logout(a.account(), a.str("mode")?, a.str("dir")?)),
            "logout_all" => j!(s.logout_all(a.str("mode")?, a.str("dir")?)),
            "preferences" => j!(s.preferences()),
            "locale_strings" => j!(s.locale_strings()),
            "set_preferences" => j!(s.set_preferences(&a.pairs("values")?)),
            "reset_preferences" => j!(s.reset_preferences()),
            "reset_local_data" => j!(s.reset_local_data(a.account())),
            "move_lost_and_found" => j!(s.move_lost_and_found(a.account(), a.str("dest")?)),
            "verbose_logging" => j!(s.verbose_logging()),
            "set_verbose_logging" => j!(s.set_verbose_logging(a.bool("on")?)),
            "generate_diagnostics" => j!(s.generate_diagnostics()),
            "service_version" => j!(s.service_version()),
            "update_info" => j!(s.update_info()),
            "check_update" => j!(s.check_update()),
            "start_update" => j!(s.start_update()),
            "open_release" => j!(s.open_release()),
            "restart" => j!(s.restart()),
            "quit" => j!(s.quit()),
            _ => return Err(UiError::new("UnknownMethod", method)),
        };
        self.settle(reply)
    }

    /// A pasta do Drive da conta atual: a do Espelho, se houver, senão a montagem.
    pub async fn mount_point(&self) -> Result<String, UiError> {
        let (mirror, status) = tokio::join!(self.service.mirror(""), self.service.status(""));
        let mirror = self.settle(mirror)?;
        if !mirror.is_empty() {
            return Ok(mirror);
        }
        Ok(self.settle(status)?.mount_point)
    }

    /// A pasta do computador `id` da conta, pelo que o serviço guarda.
    pub async fn local_folder_path(&self, account: &str, id: i64) -> Result<String, UiError> {
        let folders = self.settle(self.service.local_folders().await)?;
        folders
            .into_iter()
            .find(|f| f.id == id && f.account == account)
            .map(|f| f.path)
            .ok_or_else(|| UiError::new("NotFound", id.to_string()))
    }

    /// Passa o erro para a página e anota se o serviço respondeu: qualquer resposta (mesmo um
    /// erro do serviço) mostra que ele está no ar.
    fn settle<T>(&self, reply: Result<T, ServiceError>) -> Result<T, UiError> {
        let reply = reply.map_err(|e| ui_error(e, &self.i18n));
        let down = matches!(&reply, Err(e) if e.name == UNAVAILABLE);
        let was_up = self.up.swap(!down, Ordering::Relaxed);
        if !was_up && !down {
            self.returned.store(true, Ordering::Relaxed);
        }
        reply
    }

    /// Repassa os sinais do serviço para `emit` enquanto a conexão durar.
    pub async fn forward_signals(&self, emit: Emit) -> zbus::Result<()> {
        let s = &self.service;
        let (status, update, activity, notifications, preferences, folders, login) = futures_util::try_join!(
            s.receive_status_changed(),
            s.receive_update_changed(),
            s.receive_activity_changed(),
            s.receive_notifications_changed(),
            s.receive_preferences_changed(),
            s.receive_local_folders_changed(),
            s.receive_login_finished(),
        )?;
        let login = login.map(|signal| {
            let payload = signal.args().map_or(
                Value::Null,
                |a| json!({ "ok": a.ok, "email": a.email, "error": a.error }),
            );
            ("login-finished", payload)
        });
        let streams: Vec<BoxStream<'static, (&'static str, Value)>> = vec![
            status.map(named("status-changed")).boxed(),
            update.map(named("update-changed")).boxed(),
            activity.map(named("activity-changed")).boxed(),
            notifications.map(named("notifications-changed")).boxed(),
            preferences.map(named("preferences-changed")).boxed(),
            folders.map(named("local-folders-changed")).boxed(),
            login.boxed(),
        ];
        let mut all = select_all(streams);
        tokio::spawn(async move {
            while let Some((name, payload)) = all.next().await {
                emit(name, payload);
            }
        });
        Ok(())
    }

    /// A versão do serviço, se ele for de outra versão que esta janela (ver
    /// `gdl_common::relaunch::outdated_for`); `None` sem serviço ou na mesma versão.
    pub async fn outdated_service(&self) -> Option<String> {
        let version = self.service.service_version().await.ok()?;
        gdl_common::relaunch::outdated_for(&version).then_some(version)
    }

    /// Enquanto o serviço estiver fora, tenta a cada `every`; quando ele volta (por esta tentativa
    /// ou por uma chamada das telas), emite `service-up` (as telas recarregam o que mostram),
    /// depois de passar a versão dele a `on_outdated` se for outra (uma atualização o trocou de
    /// programa). Quando o nome do serviço perde o dono, emite `service-down` na hora (as telas
    /// mostram o aviso sem esperar uma chamada falhar).
    pub async fn watch(
        self: Arc<Self>,
        every: Duration,
        emit: Emit,
        on_outdated: impl Fn(String) + Send + 'static,
    ) {
        let mut ticker = tokio::time::interval(every);
        ticker.set_missed_tick_behavior(tokio::time::MissedTickBehavior::Delay);
        // Sem os avisos do barramento, a queda só aparece quando uma chamada falhar.
        let mut lost = service_lost(self.service.inner().connection())
            .await
            .unwrap_or_else(|_| futures_util::stream::pending().boxed());
        loop {
            tokio::select! {
                _ = ticker.tick() => {
                    if !self.is_up() {
                        let _ = self.call("status", Value::Null).await;
                    }
                    // Confere a versão em todo tique, mesmo sem uma chamada nova: depois de uma
                    // atualização a janela fecha e reabre no programa novo sozinha, ainda que o
                    // contrato de `Status` tenha mudado ou o sinal de queda não chegue.
                    if let Some(version) = self.outdated_service().await {
                        on_outdated(version);
                    }
                    if self.returned.swap(false, Ordering::Relaxed) {
                        emit("service-up", Value::Null);
                    }
                }
                Some(_) = lost.next() => {
                    self.up.store(false, Ordering::Relaxed);
                    emit("service-down", Value::Null);
                }
            }
        }
    }
}

/// Um sinal sem argumentos vira o evento `name`.
fn named<T>(name: &'static str) -> impl FnMut(T) -> (&'static str, Value) {
    move |_| (name, Value::Null)
}

/// O nome do erro de serviço fora do ar.
const UNAVAILABLE: &str = "Unavailable";

fn ui_error(e: ServiceError, i18n: &I18n) -> UiError {
    let name = e.short_name();
    match e {
        ServiceError::ZBus(e) if unavailable(&e) => UiError::new(UNAVAILABLE, e.to_string()),
        e => UiError::new(name, i18n.error_text(&e.into_message())),
    }
}

/// O serviço não está lá (nunca subiu, saiu, está reiniciando ou travou).
fn unavailable(e: &zbus::Error) -> bool {
    nobody_there(e)
        || matches!(e, zbus::Error::InputOutput(_))
        || matches!(e, zbus::Error::FDO(err) if matches!(err.as_ref(), zbus::fdo::Error::NoReply(_)))
        || matches!(e, zbus::Error::MethodError(name, ..)
            if name.as_str() == "org.freedesktop.DBus.Error.NoReply")
}

fn to_json<T: Serialize>(reply: Result<T, ServiceError>) -> Result<Value, ServiceError> {
    reply.map(|v| serde_json::to_value(v).unwrap_or(Value::Null))
}

#[cfg(test)]
mod tests {
    use std::sync::Mutex;

    use gdl_ipc::testing::{PrivateBus, p2p_pair};
    use gdl_ipc::{BUS_NAME, OBJECT_PATH, SearchResult, Status, UpdateInfo};
    use zbus::object_server::SignalEmitter;

    use super::*;

    /// Um serviço de mentira, com só o que os testes usam.
    struct FakeService;

    #[cfg_attr(
        not(gerasync),
        zbus::interface(name = "io.github.junior9283.GDriveDesktopLinux1.Service")
    )]
    #[cfg_attr(
        gerasync,
        zbus::interface(name = "io.github.junior9283.GeraSync1.Service")
    )]
    impl FakeService {
        async fn status(&self, _account: &str) -> Result<Status, ServiceError> {
            Err(ServiceError::NotLoggedIn("nenhuma conta conectada".into()))
        }

        async fn pin(&self, path: &str) -> Result<(), ServiceError> {
            if path == "/Meu Drive/a" {
                Ok(())
            } else {
                Err(ServiceError::NotFound(path.into()))
            }
        }

        async fn search(
            &self,
            account: &str,
            query: &str,
        ) -> Result<Vec<SearchResult>, ServiceError> {
            Ok(vec![SearchResult {
                name: format!("{account}|{query}"),
                ..SearchResult::default()
            }])
        }

        async fn begin_login(
            &self,
            client_id: &str,
            client_secret: &str,
            expected: &str,
        ) -> Result<String, ServiceError> {
            Ok(format!("{client_id}|{client_secret}|{expected}"))
        }

        fn update_info(&self) -> UpdateInfo {
            UpdateInfo {
                version: "9.9.9".into(),
                can_install: true,
                step: "available".into(),
            }
        }

        fn start_update(&self) -> Result<(), ServiceError> {
            Err(ServiceError::Refused("updating".into()))
        }

        fn service_version(&self) -> String {
            "99.0.0".into()
        }

        #[zbus(signal)]
        async fn status_changed(emitter: &SignalEmitter<'_>) -> zbus::Result<()>;

        #[zbus(signal)]
        async fn update_changed(emitter: &SignalEmitter<'_>) -> zbus::Result<()>;
    }

    /// Espera (até 2 s) o primeiro evento chegar em `seen`.
    async fn wait_seen(seen: &Mutex<Vec<&'static str>>) {
        for _ in 0..200 {
            if !seen.lock().unwrap().is_empty() {
                return;
            }
            tokio::time::sleep(Duration::from_millis(10)).await;
        }
    }

    async fn bridge_with_fake() -> (Connection, Bridge) {
        let (server, client) = p2p_pair().await;
        server
            .object_server()
            .at(OBJECT_PATH, FakeService)
            .await
            .unwrap();
        (server, Bridge::new(&client).await.unwrap())
    }

    #[tokio::test]
    async fn bridge_rejects_unknown_method() {
        let (_server, bridge) = bridge_with_fake().await;

        let e = bridge.call("drop_everything", json!({})).await.unwrap_err();
        assert_eq!(e.name, "UnknownMethod");

        let e = bridge.call("pin", json!({})).await.unwrap_err();
        assert_eq!(e.name, "InvalidArgs");
        let e = bridge.call("pin", json!({ "path": 3 })).await.unwrap_err();
        assert_eq!(e.name, "InvalidArgs");
        assert_eq!(
            bridge.call("pin", json!({ "path": "/Meu Drive/a" })).await,
            Ok(Value::Null)
        );
    }

    #[tokio::test]
    async fn account_goes_first_and_defaults_to_the_first_account() {
        let (_server, bridge) = bridge_with_fake().await;

        let with = bridge
            .call(
                "search",
                json!({ "account": "ana@example.com", "query": "x" }),
            )
            .await;
        let without = bridge.call("search", json!({ "query": "x" })).await;

        let name = |reply: Result<Value, UiError>| reply.unwrap()[0]["name"].clone();
        assert_eq!(name(with), "ana@example.com|x");
        assert_eq!(name(without), "|x");
    }

    #[tokio::test]
    async fn account_is_ignored_by_methods_that_do_not_use_it() {
        let (_server, bridge) = bridge_with_fake().await;

        let reply = bridge
            .call(
                "pin",
                json!({ "path": "/Meu Drive/a", "account": "ana@example.com" }),
            )
            .await;

        assert_eq!(reply, Ok(Value::Null));
    }

    #[tokio::test]
    async fn login_credentials_and_expected_account_are_optional() {
        let (_server, bridge) = bridge_with_fake().await;

        let first = bridge
            .call(
                "begin_login",
                json!({ "client_id": "id", "client_secret": "s" }),
            )
            .await;
        let again = bridge
            .call("begin_login", json!({ "expected": "ana@example.com" }))
            .await;

        assert_eq!(first, Ok(json!("id|s|")));
        assert_eq!(again, Ok(json!("||ana@example.com")));
    }

    #[test]
    fn technical_errors_are_localized_for_the_window() {
        let es = I18n::new("es_MX");
        let e = ui_error(
            ServiceError::Failed("sem permissão para esta ação no Drive".into()),
            &es,
        );
        assert_eq!(e.name, "Failed");
        assert_eq!(e.message, "sin permiso para realizar esta acción en Drive");
        let unknown = ui_error(ServiceError::Failed("sem registro".into()), &es);
        assert_eq!(unknown.message, "sem registro");
    }

    #[tokio::test]
    async fn bridge_maps_dbus_error_name() {
        let (_server, bridge) = bridge_with_fake().await;

        let e = bridge.call("status", Value::Null).await.unwrap_err();

        assert_eq!(e, UiError::new("NotLoggedIn", "nenhuma conta conectada"));
        let e = bridge
            .call("pin", json!({ "path": "/x" }))
            .await
            .unwrap_err();
        assert_eq!((e.name.as_str(), e.message.as_str()), ("NotFound", "/x"));
        assert!(bridge.is_up());
    }

    #[tokio::test]
    async fn signals_become_events() {
        let (server, bridge) = bridge_with_fake().await;
        let seen = Arc::new(Mutex::new(Vec::new()));
        let emit: Emit = Arc::new({
            let seen = seen.clone();
            move |name, _| seen.lock().unwrap().push(name)
        });
        bridge.forward_signals(emit).await.unwrap();

        let iface = server
            .object_server()
            .interface::<_, FakeService>(OBJECT_PATH)
            .await
            .unwrap();
        FakeService::status_changed(iface.signal_emitter())
            .await
            .unwrap();

        wait_seen(&seen).await;
        assert_eq!(*seen.lock().unwrap(), ["status-changed"]);
    }

    #[tokio::test]
    async fn update_calls_and_signal_reach_the_window() {
        let (server, bridge) = bridge_with_fake().await;
        let info = bridge.call("update_info", json!({})).await.unwrap();
        assert_eq!(info["version"], "9.9.9");
        assert_eq!(info["can_install"], true);
        let e = bridge.call("start_update", json!({})).await.unwrap_err();
        assert_eq!(e.name, "Refused");

        let seen = Arc::new(Mutex::new(Vec::new()));
        let emit: Emit = Arc::new({
            let seen = seen.clone();
            move |name, _| seen.lock().unwrap().push(name)
        });
        bridge.forward_signals(emit).await.unwrap();
        let iface = server
            .object_server()
            .interface::<_, FakeService>(OBJECT_PATH)
            .await
            .unwrap();
        FakeService::update_changed(iface.signal_emitter())
            .await
            .unwrap();
        wait_seen(&seen).await;
        assert_eq!(*seen.lock().unwrap(), ["update-changed"]);
    }

    #[tokio::test]
    async fn another_service_version_is_outdated() {
        let (_server, bridge) = bridge_with_fake().await;
        assert_eq!(bridge.outdated_service().await.as_deref(), Some("99.0.0"));

        let bus = PrivateBus::start();
        let alone = Bridge::new(&bus.connect().await).await.unwrap();
        assert_eq!(alone.outdated_service().await, None, "sem serviço");
    }

    /// Mesmo com a ponte já no ar e sem uma chamada nova, o relógio percebe que o serviço é de
    /// outra versão e pede a troca da janela (é o que faz a atualização fechar e reabrir sozinha).
    #[tokio::test]
    async fn watch_notices_an_outdated_service_on_tick() {
        let bus = PrivateBus::start();
        let bridge = Arc::new(Bridge::new(&bus.connect().await).await.unwrap());
        let service = bus.connect().await;
        service
            .object_server()
            .at(OBJECT_PATH, FakeService)
            .await
            .unwrap();
        service.request_name(BUS_NAME).await.unwrap();
        assert!(bridge.call("status", Value::Null).await.is_err());
        assert!(bridge.is_up(), "o erro de negócio não derruba a ponte");

        let (outdated_tx, mut outdated) = tokio::sync::mpsc::unbounded_channel();
        let emit: Emit = Arc::new(|_, _| {});
        tokio::spawn(
            bridge
                .clone()
                .watch(Duration::from_millis(30), emit, move |version| {
                    let _ = outdated_tx.send(version);
                }),
        );
        let got = tokio::time::timeout(Duration::from_secs(5), outdated.recv()).await;
        assert_eq!(got.ok().flatten().as_deref(), Some("99.0.0"));
    }

    #[tokio::test]
    async fn a_failed_call_also_counts_as_down() {
        let bus = PrivateBus::start();
        let bridge = Arc::new(Bridge::new(&bus.connect().await).await.unwrap());
        let (tx, mut events) = tokio::sync::mpsc::unbounded_channel();
        let emit: Emit = Arc::new(move |name, _| {
            let _ = tx.send(name);
        });
        // O relógio já roda quando a queda aparece, numa chamada das telas (sem sinal do
        // barramento).
        tokio::spawn(
            bridge
                .clone()
                .watch(Duration::from_millis(50), emit, |_| {}),
        );
        let e = bridge.call("status", Value::Null).await.unwrap_err();
        assert_eq!(e.name, UNAVAILABLE);

        let service = bus.connect().await;
        service
            .object_server()
            .at(OBJECT_PATH, FakeService)
            .await
            .unwrap();
        service.request_name(BUS_NAME).await.unwrap();
        let event = tokio::time::timeout(Duration::from_secs(5), events.recv()).await;
        assert_eq!(event.ok().flatten(), Some("service-up"));
    }

    #[tokio::test]
    async fn service_down_gives_unavailable() {
        let bus = PrivateBus::start();
        let bridge = Arc::new(Bridge::new(&bus.connect().await).await.unwrap());

        let e = bridge.call("status", Value::Null).await.unwrap_err();
        assert_eq!(e.name, UNAVAILABLE);
        assert!(!bridge.is_up());

        // O serviço sobe: a ponte percebe sozinha e avisa as telas.
        let (tx, mut up) = tokio::sync::mpsc::unbounded_channel();
        let emit: Emit = Arc::new(move |name, _| {
            let _ = tx.send(name);
        });
        let (outdated_tx, mut outdated) = tokio::sync::mpsc::unbounded_channel();
        let on_outdated = move |version| {
            let _ = outdated_tx.send(version);
        };
        tokio::spawn(
            bridge
                .clone()
                .watch(Duration::from_millis(50), emit, on_outdated),
        );
        let service = bus.connect().await;
        service
            .object_server()
            .at(OBJECT_PATH, FakeService)
            .await
            .unwrap();
        service.request_name(BUS_NAME).await.unwrap();

        let event = tokio::time::timeout(Duration::from_secs(5), up.recv()).await;
        assert_eq!(event.ok().flatten(), Some("service-up"));
        assert!(bridge.is_up());
        // O serviço falso diz ser a 99.0.0: a janela seria trocada pelo programa novo.
        assert_eq!(outdated.try_recv().ok().as_deref(), Some("99.0.0"));

        // O serviço sai: o aviso vem do barramento, sem nenhuma chamada falhar antes.
        service.release_name(BUS_NAME).await.unwrap();
        let event = tokio::time::timeout(Duration::from_secs(5), up.recv()).await;
        assert_eq!(event.ok().flatten(), Some("service-down"));
        assert!(!bridge.is_up());

        // Volta (numa atualização, outro programa) e uma tela chama antes do relógio: a
        // volta ainda confere a versão e avisa as telas.
        service.request_name(BUS_NAME).await.unwrap();
        let _ = bridge.call("status", Value::Null).await;
        assert!(bridge.is_up(), "a chamada já achou o serviço");
        let event = tokio::time::timeout(Duration::from_secs(5), up.recv()).await;
        assert_eq!(event.ok().flatten(), Some("service-up"));
        assert_eq!(outdated.try_recv().ok().as_deref(), Some("99.0.0"));
    }
}
