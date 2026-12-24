//! Textos traduzidos (pt-BR, inglês, espanhol do México e mais idiomas) em arquivos Fluent.
//!
//! Os três idiomas históricos vão embutidos no programa. Os demais ficam no repositório e são
//! baixados para `<data_dir>/locales/<código>` quando o usuário escolhe o idioma (ou quando o
//! idioma do sistema é um deles).

use std::path::PathBuf;
use std::sync::{Arc, RwLock};
use std::time::Duration;

use fluent_bundle::concurrent::FluentBundle;
use fluent_bundle::{FluentArgs, FluentResource};
use unic_langid::LanguageIdentifier;

use crate::brand::{LOCALES_URL, PACKAGE};
use crate::fs::write_atomic;
use crate::paths::{Paths, create_private_dir};

/// O `gerasync.ftl` de `lang`, que no GeraSync troca o nome do app nos textos; vazio na variante
/// de sempre.
#[cfg(gerasync)]
macro_rules! brand_ftl {
    ($lang:literal) => {
        include_str!(concat!("../../../locales/", $lang, "/gerasync.ftl"))
    };
}
#[cfg(not(gerasync))]
macro_rules! brand_ftl {
    ($lang:literal) => {
        ""
    };
}

const PT_BR: &str = include_str!("../../../locales/pt-BR/main.ftl");
const EN: &str = include_str!("../../../locales/en/main.ftl");
const ES_MX: &str = include_str!("../../../locales/es-MX/main.ftl");
const BRAND_PT_BR: &str = brand_ftl!("pt-BR");
const BRAND_EN: &str = brand_ftl!("en");
const BRAND_ES_MX: &str = brand_ftl!("es-MX");
const UI_PT_BR_RAW: &str = include_str!("../../../locales/pt-BR/ui.ftl");
const UI_EN_RAW: &str = include_str!("../../../locales/en/ui.ftl");
const UI_ES_MX_RAW: &str = include_str!("../../../locales/es-MX/ui.ftl");

/// Os idiomas que vão embutidos no programa.
pub const EMBEDDED_LOCALES: &[&str] = &["pt-BR", "es-MX", "en"];
/// Os idiomas que só existem no repositório e são baixados ao serem escolhidos.
pub const DOWNLOADABLE_LOCALES: &[&str] =
    &["zh-CN", "hi", "ar", "fr", "ru", "nah", "yua", "mix", "tzo"];
/// Todos os idiomas oferecidos, na ordem em que a tela mostra.
pub const LOCALES: &[&str] = &[
    "es-MX", "pt-BR", "en", "zh-CN", "hi", "ar", "fr", "ru", "nah", "yua", "mix", "tzo",
];

/// Um idioma da lista (`es-MX`, `zh-CN`, `nah`…)?
pub fn is_locale(locale: &str) -> bool {
    LOCALES.contains(&locale)
}

/// Um idioma que não vai embutido e precisa ser baixado do repositório?
pub fn is_downloadable(locale: &str) -> bool {
    DOWNLOADABLE_LOCALES.contains(&locale)
}

/// Idioma do sistema, pelas variáveis `LC_ALL`, `LC_MESSAGES` e `LANG`, nessa ordem.
pub fn env_lang() -> String {
    ["LC_ALL", "LC_MESSAGES", "LANG"]
        .iter()
        .find_map(|var| std::env::var(var).ok().filter(|v| !v.is_empty()))
        .unwrap_or_default()
}

/// O idioma para `lang` (formato de `LANG`, como `pt_BR.UTF-8`, ou um código já canônico):
/// `pt-BR` quando começa com `pt`, `es-MX` quando começa com `es`, `zh-CN` para `zh`, e os
/// demais códigos suportados; o que não for conhecido cai em `en`.
pub fn language(lang: &str) -> &'static str {
    let code = lang.trim();
    if let Some(found) = LOCALES.iter().find(|l| l.eq_ignore_ascii_case(code)) {
        return found;
    }
    let primary = code
        .split(['_', '-', '.', '@'])
        .next()
        .unwrap_or("")
        .to_ascii_lowercase();
    match primary.as_str() {
        "pt" => "pt-BR",
        "es" => "es-MX",
        "zh" => "zh-CN",
        "hi" => "hi",
        "ar" => "ar",
        "fr" => "fr",
        "ru" => "ru",
        "nah" => "nah",
        "yua" => "yua",
        "mix" => "mix",
        "tzo" => "tzo",
        _ => "en",
    }
}

struct Sources {
    main: String,
    ui: String,
    brand: String,
}

fn embedded_sources(locale: &str) -> Option<Sources> {
    let (main, ui, brand) = match locale {
        "pt-BR" => (PT_BR, UI_PT_BR_RAW, BRAND_PT_BR),
        "es-MX" => (ES_MX, UI_ES_MX_RAW, BRAND_ES_MX),
        "en" => (EN, UI_EN_RAW, BRAND_EN),
        _ => return None,
    };
    Some(Sources {
        main: main.to_string(),
        ui: ui.to_string(),
        brand: brand.to_string(),
    })
}

/// Pasta onde ficam guardados os idiomas baixados do repositório.
pub fn locale_dir(paths: &Paths, locale: &str) -> PathBuf {
    paths.data_dir.join("locales").join(locale)
}

fn downloaded_sources(locale: &str, paths: &Paths) -> Option<Sources> {
    let dir = locale_dir(paths, locale);
    let main = std::fs::read_to_string(dir.join("main.ftl")).ok()?;
    let ui = std::fs::read_to_string(dir.join("ui.ftl")).ok()?;
    let brand = std::fs::read_to_string(dir.join("gerasync.ftl")).unwrap_or_default();
    Some(Sources { main, ui, brand })
}

fn sources_for(locale: &str, paths: &Paths) -> Option<(String, Sources)> {
    let canonical = language(locale);
    if !is_locale(canonical) {
        return None;
    }
    let sources = match embedded_sources(canonical) {
        Some(sources) => sources,
        None if is_downloadable(canonical) => downloaded_sources(canonical, paths)?,
        None => return None,
    };
    Some((canonical.to_string(), sources))
}

pub fn combine_ui(ui: &str, brand: &str) -> String {
    if brand.trim().is_empty() {
        ui.to_string()
    } else {
        format!("{ui}\n{brand}")
    }
}

fn combined_ui(sources: &Sources) -> String {
    combine_ui(&sources.ui, &sources.brand)
}

/// O idioma efetivo: a preferência `Language` do usuário, ou o idioma do sistema quando ela
/// não está definida.
pub fn desired_locale(paths: &Paths, system_lang: &str) -> String {
    let preferred = crate::config::load_preferences(paths)
        .ok()
        .and_then(|(prefs, _)| prefs.language);
    match preferred {
        Some(locale) => language(&locale).to_string(),
        None => language(system_lang).to_string(),
    }
}

/// Os textos completos de `locale` (ou do inglês embutido): `(idioma carregado, main.ftl,
/// ui.ftl, gerasync.ftl)`. Serve para a janela receber do serviço o mesmo idioma das notificações.
pub fn locale_sources(locale: &str, paths: &Paths) -> (String, String, String, String) {
    if let Some((actual, sources)) = sources_for(locale, paths) {
        return (actual, sources.main, sources.ui, sources.brand);
    }
    let sources = embedded_sources("en").expect("inglês embutido");
    ("en".to_string(), sources.main, sources.ui, sources.brand)
}

/// `locale` está pronto para uso: embutido ou baixado em `<data_dir>/locales`.
pub fn locale_installed(paths: &Paths, locale: &str) -> bool {
    let locale = language(locale);
    if EMBEDDED_LOCALES.contains(&locale) {
        return true;
    }
    if !is_downloadable(locale) {
        return false;
    }
    let dir = locale_dir(paths, locale);
    ["main.ftl", "ui.ftl", "gerasync.ftl"]
        .iter()
        .all(|file| dir.join(file).is_file())
}

/// O `ui.ftl` do idioma (com o `gerasync.ftl` junto, no GeraSync) e o idioma realmente carregado;
/// se o arquivo baixado não existir, cai no inglês embutido.
pub fn ui_locale_and_source(locale: &str, paths: &Paths) -> (String, String) {
    if let Some((actual, sources)) = sources_for(locale, paths) {
        return (actual, combined_ui(&sources));
    }
    let sources = embedded_sources("en").expect("inglês embutido");
    ("en".to_string(), combined_ui(&sources))
}

/// O arquivo `ui.ftl` (textos da janela) do idioma `language` (com o `gerasync.ftl`, no
/// GeraSync), para quem já tem um idioma em mãos; sem o arquivo baixado, cai no inglês.
pub fn ui_source(language: &str) -> String {
    let locale = self::language(language);
    ui_locale_and_source(locale, &Paths::from_env()).1
}

fn build_bundle(locale: &str, sources: &Sources) -> Option<FluentBundle<FluentResource>> {
    let langid: LanguageIdentifier = locale.parse().ok()?;
    let mut bundle = FluentBundle::new_concurrent(vec![langid]);
    bundle.set_use_isolating(false);
    let main = FluentResource::try_new(sources.main.clone()).ok()?;
    bundle.add_resource(main).ok()?;
    if !sources.brand.trim().is_empty() {
        let brand = FluentResource::try_new(sources.brand.clone()).ok()?;
        bundle.add_resource_overriding(brand);
    }
    Some(bundle)
}

struct State {
    locale: String,
    bundle: FluentBundle<FluentResource>,
}

impl State {
    fn load(paths: &Paths, locale: &str) -> State {
        if let Some((actual, sources)) = sources_for(locale, paths)
            && let Some(bundle) = build_bundle(&actual, &sources)
        {
            return State {
                locale: actual,
                bundle,
            };
        }
        if language(locale) != "en" {
            tracing::warn!(idioma = %locale, "idioma indisponível ou inválido; usando inglês");
        }
        let sources = embedded_sources("en").expect("inglês embutido");
        let bundle = build_bundle("en", &sources).expect("inglês embutido válido");
        State {
            locale: "en".into(),
            bundle,
        }
    }

    fn format(&self, key: &str, fargs: FluentArgs) -> String {
        let Some(pattern) = self.bundle.get_message(key).and_then(|m| m.value()) else {
            return key.to_string();
        };
        let mut errors = vec![];
        self.bundle
            .format_pattern(pattern, Some(&fargs), &mut errors)
            .into_owned()
    }
}

/// Textos do app (`main.ftl`) no idioma escolhido; os da janela (`ui.ftl`) vão crus para o
/// front-end (`ui_locale_and_source`). É compartilhável e pode trocar de idioma sem reiniciar.
#[derive(Clone)]
pub struct I18n {
    inner: Arc<RwLock<State>>,
}

impl I18n {
    /// `lang` no formato das variáveis `LANG`/`LC_MESSAGES`, como `pt_BR.UTF-8`, ou um código
    /// canônico (`zh-CN`, `nah`). Não lê a preferência do usuário.
    pub fn new(lang: &str) -> I18n {
        Self::for_locale(&Paths::from_env(), language(lang))
    }

    /// Idioma `locale` (ou o inglês embutido se o arquivo ainda não foi baixado).
    pub fn for_locale(paths: &Paths, locale: &str) -> I18n {
        I18n {
            inner: Arc::new(RwLock::new(State::load(paths, locale))),
        }
    }

    /// Idioma efetivo para `system_lang`: a preferência `Language` ou o idioma do sistema.
    pub fn from_paths(paths: &Paths, system_lang: &str) -> I18n {
        Self::for_locale(paths, &desired_locale(paths, system_lang))
    }

    /// Idioma efetivo do ambiente (`LANG` e a preferência do usuário).
    pub fn from_env() -> I18n {
        Self::from_paths(&Paths::from_env(), &env_lang())
    }

    /// Troca os textos para `locale` (mantendo o inglês se o arquivo não estiver disponível) e
    /// devolve o idioma realmente carregado. Quem compartilha o `I18n` vê a troca na hora.
    pub fn set_locale(&self, paths: &Paths, locale: &str) -> String {
        let state = State::load(paths, locale);
        let loaded = state.locale.clone();
        *self.inner.write().unwrap_or_else(|e| e.into_inner()) = state;
        loaded
    }

    /// Troca os textos pelos que o serviço mandou (a janela não lê a pasta de dados do serviço).
    pub fn set_sources(&self, locale: &str, main: &str, brand: &str) {
        let sources = Sources {
            main: main.to_string(),
            ui: String::new(),
            brand: brand.to_string(),
        };
        if let Some(bundle) = build_bundle(locale, &sources) {
            let mut state = self.inner.write().unwrap_or_else(|e| e.into_inner());
            *state = State {
                locale: locale.to_string(),
                bundle,
            };
        }
    }

    /// Relê o idioma efetivo (preferência ou sistema) e devolve o idioma carregado.
    pub fn reload_from_paths(&self, paths: &Paths, system_lang: &str) -> String {
        let wanted = desired_locale(paths, system_lang);
        self.set_locale(paths, &wanted)
    }

    /// O idioma realmente carregado (`en` se o pedido não estava disponível).
    pub fn locale(&self) -> String {
        self.inner
            .read()
            .unwrap_or_else(|e| e.into_inner())
            .locale
            .clone()
    }

    /// Texto traduzido de `key`; se a chave não existir, devolve a própria chave.
    pub fn tr(&self, key: &str, args: &[(&str, &str)]) -> String {
        let fargs: FluentArgs = args.iter().copied().collect();
        self.format(key, fargs)
    }

    /// `tr` com `$count` como número, para os plurais (`[1]`, `*[other]`) escolherem a forma.
    pub fn tr_count(&self, key: &str, count: u64) -> String {
        let mut args = FluentArgs::new();
        args.set("count", count);
        self.format(key, args)
    }

    /// Traduz as mensagens técnicas dos erros do motor/Drive (que vêm em português do
    /// `thiserror`) para o idioma do app. Mensagem desconhecida volta como veio.
    pub fn error_text(&self, message: &str) -> String {
        let key = match message {
            "sem conexão com o Google Drive" => "err-drive-offline",
            "o item não existe mais no Drive" => "err-drive-not-found",
            "sem permissão para esta ação no Drive" => "err-drive-permission",
            "a organização bloqueou esta conta para o Google Drive" => {
                "err-drive-account-disabled"
            }
            "o armazenamento da conta está cheio" => "err-drive-quota",
            "limite diário de envio do Google Drive atingido" => "err-drive-upload-limit",
            "o arquivo é maior do que o Google Drive aceita" => "err-drive-too-large",
            "limite de download deste arquivo atingido; tente mais tarde" => {
                "err-drive-download-limit"
            }
            "a pasta passaria do limite de níveis do Google Drive" => "err-drive-folder-deep",
            "a pasta ou o drive compartilhado chegou ao limite de itens do Google Drive" => {
                "err-drive-drive-full"
            }
            "o Google pediu para diminuir o ritmo" => "err-drive-rate-limit",
            "já existe um item com este ID no Drive" => "err-drive-already-exists",
            "o Google não aceitou o acesso da conta" => "err-drive-unauthorized",
            "o acesso à conta foi revogado; é preciso entrar de novo" => "err-auth-revoked",
            "o login não foi concluído a tempo" => "err-auth-timeout",
            "o acesso à conta foi recusado" => "err-auth-denied",
            "a organização não permite usar esta conta neste app" => "err-auth-org-blocked",
            "a conta está desativada" => "err-auth-disabled",
            "sem conexão e o trecho ainda não foi baixado" => "err-cache-offline",
            "pouco espaço livre em disco para o cache" => "err-cache-disk-full",
            "o item não existe" => "err-item-missing",
            "a conta ainda não foi indexada" => "err-engine-not-indexed",
            "o arquivo tem alterações locais que ainda não foram enviadas" => {
                "err-engine-local-edits"
            }
            "o arquivo ainda não foi enviado para o Google Drive" => "err-engine-not-uploaded",
            "o Drive compartilhado tem arquivos que ainda não foram enviados" => {
                "err-engine-drive-pending"
            }
            "o nome do Drive compartilhado está vazio" => "err-engine-empty-name",
            "a API não move pastas entre o Meu Drive e os Drives compartilhados" => {
                "err-engine-cross-drive"
            }
            "a pasta de cima ainda não existe no Drive" => "err-folder-parent-missing",
            "o caminho passa por um link simbólico" => "err-folder-symlink",
            "envio segurado: atividade suspeita nos arquivos" => "err-folder-held",
            _ => "",
        };
        if !key.is_empty() {
            return self.tr(key, &[]);
        }
        for (prefix, key) in [
            ("o Google Drive respondeu ", "err-drive-http"),
            (
                "resposta inesperada do Google Drive: ",
                "err-drive-protocol",
            ),
            ("link de imagem recusado: ", "err-drive-refused-link"),
            ("erro ao ler o arquivo local: ", "err-drive-local-io"),
            ("falha de rede ao falar com o Google: ", "err-auth-network"),
            ("o servidor de login respondeu ", "err-auth-server"),
            (
                "não foi possível abrir o retorno do login no computador: ",
                "err-auth-callback",
            ),
            ("erro no arquivo do cache: ", "err-cache-file"),
            ("erro de arquivo local: ", "err-engine-local-io"),
            ("erro no chaveiro do sistema: ", "err-keyring"),
            ("credenciais guardadas ilegíveis: ", "err-keyring-creds"),
            ("imagem inválida: ", "err-thumb-invalid"),
            ("falha ao gravar o PNG: ", "err-thumb-write"),
            ("erro no banco: ", "err-store-db"),
            ("valor inválido no banco: ", "err-store-value"),
        ] {
            if let Some(detail) = message.strip_prefix(prefix) {
                return self.tr(key, &[("detail", detail)]);
            }
        }
        message.to_string()
    }

    fn format(&self, key: &str, fargs: FluentArgs) -> String {
        self.inner
            .read()
            .unwrap_or_else(|e| e.into_inner())
            .format(key, fargs)
    }
}

/// Tamanho máximo de um arquivo de idioma baixado (os atuais têm menos de 50 KB).
const MAX_LOCALE_BYTES: usize = 512 * 1024;
const LOCALE_FILES: [&str; 3] = ["main.ftl", "ui.ftl", "gerasync.ftl"];

async fn fetch_locale_files(
    locale: &str,
    base_url: &str,
) -> Result<Vec<(&'static str, String)>, String> {
    let client = reqwest::Client::builder()
        .user_agent(format!("{PACKAGE}/{}", env!("CARGO_PKG_VERSION")))
        .connect_timeout(Duration::from_secs(10))
        .timeout(Duration::from_secs(30))
        .build()
        .map_err(|e| e.to_string())?;
    let base = base_url.trim_end_matches('/');
    let mut files = Vec::with_capacity(LOCALE_FILES.len());
    for file in LOCALE_FILES {
        let url = format!("{base}/{locale}/{file}");
        let resp = client
            .get(&url)
            .send()
            .await
            .map_err(|e| format!("{file}: {e}"))?;
        if !resp.status().is_success() {
            return Err(format!("{file}: HTTP {}", resp.status()));
        }
        if resp
            .content_length()
            .is_some_and(|n| n > MAX_LOCALE_BYTES as u64)
        {
            return Err(format!("{file}: arquivo grande demais"));
        }
        let bytes = resp.bytes().await.map_err(|e| format!("{file}: {e}"))?;
        if bytes.len() > MAX_LOCALE_BYTES {
            return Err(format!("{file}: arquivo grande demais"));
        }
        let text =
            String::from_utf8(bytes.to_vec()).map_err(|_| format!("{file}: UTF-8 inválido"))?;
        FluentResource::try_new(text.clone()).map_err(|_| format!("{file}: Fluent inválido"))?;
        files.push((file, text));
    }
    Ok(files)
}

/// Busca o idioma em `base_url` (o repositório ou um servidor de teste) e grava em
/// `<data_dir>/locales/<locale>`. Com `refresh` falso, um idioma já guardado não é baixado de
/// novo; se o download de uma atualização falhar, o guardado continua valendo.
pub async fn ensure_locale_at(
    paths: &Paths,
    locale: &str,
    refresh: bool,
    base_url: &str,
) -> Result<(), String> {
    let locale = language(locale);
    if !is_downloadable(locale) {
        return Ok(());
    }
    let cached = locale_installed(paths, locale);
    if cached && !refresh {
        return Ok(());
    }
    match fetch_locale_files(locale, base_url).await {
        Ok(files) => {
            let dir = locale_dir(paths, locale);
            create_private_dir(&dir).map_err(|e| e.to_string())?;
            for (name, text) in files {
                write_atomic(&dir.join(name), text.as_bytes()).map_err(|e| e.to_string())?;
            }
            tracing::info!(idioma = locale, "idioma baixado do repositório");
            Ok(())
        }
        Err(e) => {
            if cached {
                tracing::warn!(
                    idioma = locale,
                    erro = %e,
                    "não deu para atualizar o idioma; usando o guardado"
                );
                Ok(())
            } else {
                tracing::warn!(idioma = locale, erro = %e, "não deu para baixar o idioma");
                Err(e)
            }
        }
    }
}

/// Como `ensure_locale_at`, usando o repositório do projeto e os diretórios XDG do usuário.
pub async fn ensure_locale(locale: &str, refresh: bool) -> Result<(), String> {
    ensure_locale_at(&Paths::from_env(), locale, refresh, LOCALES_URL).await
}

/// Garante o idioma efetivo (preferência ou sistema) quando ele é um dos baixados e devolve o
/// código resolvido. Sem rede, quem chama usa o inglês embutido ou o que já estiver guardado.
pub async fn ensure_effective_locale(paths: &Paths, system_lang: &str) -> Result<String, String> {
    let locale = desired_locale(paths, system_lang);
    if is_downloadable(&locale) {
        ensure_locale_at(paths, &locale, false, LOCALES_URL).await?;
    }
    Ok(locale)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn virtual_folder_names_follow_language() {
        assert_eq!(
            I18n::new("pt_BR.UTF-8").tr("folder-my-drive", &[]),
            "Meu Drive"
        );
        assert_eq!(I18n::new("de_DE").tr("folder-my-drive", &[]), "My Drive");
        assert_eq!(I18n::new("en_US").tr("folder-trash", &[]), ".Drive Trash");
        assert_eq!(I18n::new("pt").tr("folder-trash", &[]), ".Lixeira do Drive");
        assert_eq!(
            I18n::new("es_MX.UTF-8").tr("folder-my-drive", &[]),
            "Mi unidad"
        );
        assert_eq!(
            I18n::new("es_MX").tr("folder-trash", &[]),
            ".Papelera de Drive"
        );
    }

    #[test]
    fn arguments_are_interpolated_without_isolation_marks() {
        let t = I18n::new("pt_BR").tr("mount-moved", &[("path", "/x")]);
        assert_eq!(t, "A pasta do Drive foi aberta em /x");
    }

    #[test]
    fn count_chooses_the_plural_form() {
        let i18n = I18n::new("pt_BR");
        assert_eq!(i18n.tr_count("tray-syncing", 1), "Sincronizando 1 arquivo");
        assert_eq!(i18n.tr_count("tray-syncing", 3), "Sincronizando 3 arquivos");
        assert_eq!(i18n.tr_count("tray-paused", 0), "Pausado");
        let es = I18n::new("es_MX.UTF-8");
        assert_eq!(es.tr_count("tray-syncing", 1), "Sincronizando 1 archivo");
        assert_eq!(es.tr_count("tray-syncing", 3), "Sincronizando 3 archivos");
        assert_eq!(es.tr_count("tray-paused", 0), "En pausa");
    }

    #[test]
    fn technical_error_messages_are_localized() {
        let es = I18n::new("es_MX");
        assert_eq!(
            es.error_text("sem permissão para esta ação no Drive"),
            "sin permiso para realizar esta acción en Drive"
        );
        assert_eq!(
            es.error_text("o Google Drive respondeu 403"),
            "Google Drive respondió 403"
        );
        assert_eq!(
            I18n::new("en").error_text("o item não existe"),
            "the item doesn't exist"
        );
        assert_eq!(
            I18n::new("pt_BR").error_text("o item não existe"),
            "o item não existe"
        );
        assert_eq!(
            es.error_text("mensagem desconhecida"),
            "mensagem desconhecida"
        );
    }

    #[test]
    fn language_is_pt_br_es_mx_or_english() {
        assert_eq!(language("pt_PT.UTF-8"), "pt-BR");
        assert!(ui_source("pt-BR").contains("about-name ="));
        assert_eq!(I18n::new("pt_BR").tr("window-about", &[]), "Sobre");
        assert_eq!(language("es_MX.UTF-8"), "es-MX");
        assert!(ui_source("es-MX").contains("about-name ="));
        assert_eq!(I18n::new("es_MX").tr("window-about", &[]), "Acerca de");
        assert_eq!(language(""), "en");
    }

    const BASE_UI_PT_BR: &str = include_str!("../../../locales/pt-BR/ui.ftl");
    const BASE_UI_EN: &str = include_str!("../../../locales/en/ui.ftl");
    const BASE_UI_ES_MX: &str = include_str!("../../../locales/es-MX/ui.ftl");

    /// `(chave, primeira linha do valor)` de cada mensagem de um `.ftl`, na ordem.
    fn entries(source: &str) -> impl Iterator<Item = (&str, &str)> {
        source
            .lines()
            .filter(|l| !l.starts_with([' ', '#', '}']))
            .filter_map(|l| l.split_once('=').map(|(k, v)| (k.trim(), v)))
    }

    fn keys(source: &str) -> Vec<&str> {
        entries(source).map(|(key, _)| key).collect()
    }

    /// O `gerasync.ftl` só troca textos que existem: uma chave a mais seria um texto que nenhuma
    /// tela pede.
    #[test]
    fn gerasync_overrides_only_known_keys() {
        let langs = [
            (
                include_str!("../../../locales/pt-BR/gerasync.ftl"),
                PT_BR,
                BASE_UI_PT_BR,
            ),
            (
                include_str!("../../../locales/en/gerasync.ftl"),
                EN,
                BASE_UI_EN,
            ),
            (
                include_str!("../../../locales/es-MX/gerasync.ftl"),
                ES_MX,
                BASE_UI_ES_MX,
            ),
        ];
        for (brand, main, ui) in langs {
            let known: Vec<&str> = keys(main).into_iter().chain(keys(ui)).collect();
            let brand_keys = keys(brand);
            assert!(!brand_keys.is_empty());
            for key in brand_keys {
                assert!(known.contains(&key), "{key}");
            }
        }
    }

    #[cfg(gerasync)]
    #[test]
    fn gerasync_messages_never_name_the_old_app() {
        for lang in ["pt_BR", "en", "es_MX"] {
            let i18n = I18n::new(lang);
            assert_eq!(i18n.tr("notify-title", &[]), crate::brand::DISPLAY_NAME);
            // A janela fica com o último valor de cada chave (`parseFtl`, no `i18n.js`).
            let source = ui_source(language(lang));
            let ui: std::collections::HashMap<_, _> = entries(&source).collect();
            let main = match language(lang) {
                "pt-BR" => PT_BR,
                "es-MX" => ES_MX,
                _ => EN,
            };
            for key in keys(main) {
                assert!(!i18n.tr(key, &[]).contains("gdrive-desktop-linux"), "{key}");
            }
            for (key, value) in ui {
                assert!(!value.contains("gdrive-desktop-linux"), "{lang} {key}");
            }
        }
    }

    /// `(chave, valor inteiro)` de cada mensagem de um `.ftl`, com as linhas de continuação e as
    /// formas de plural (que o Fluent escreve indentadas).
    fn messages(source: &str) -> Vec<(&str, String)> {
        let mut out: Vec<(&str, String)> = Vec::new();
        for line in source.lines() {
            if line.starts_with('#') || line.trim().is_empty() {
                continue;
            }
            if line.starts_with([' ', '}']) {
                if let Some(last) = out.last_mut() {
                    last.1.push('\n');
                    last.1.push_str(line);
                }
                continue;
            }
            if let Some((key, value)) = line.split_once('=') {
                out.push((key.trim(), value.to_string()));
            }
        }
        out
    }

    /// As variáveis (`$x`) de um valor, em ordem e sem repetição.
    fn variables(value: &str) -> Vec<String> {
        let mut out: Vec<String> = Vec::new();
        let mut chars = value.char_indices().peekable();
        while let Some((_, c)) = chars.next() {
            if c != '$' {
                continue;
            }
            let mut name = String::new();
            while let Some(&(_, next)) = chars.peek() {
                if next.is_alphanumeric() || next == '_' {
                    name.push(next);
                    chars.next();
                } else {
                    break;
                }
            }
            if !name.is_empty() && !out.contains(&name) {
                out.push(name);
            }
        }
        out
    }

    /// As formas de plural/exatidão (`[one]`, `[other]`, `[0]`…) de um valor, na ordem. Só conta
    /// quando o valor tem uma seleção (`->`): os `[s/N]` de sim/não são texto, não plural.
    fn variants(value: &str) -> Vec<String> {
        if !value.contains("->") {
            return Vec::new();
        }
        value
            .lines()
            .filter_map(|line| {
                let start = line.find('[')?;
                let end = line[start..].find(']')? + start;
                let form = &line[start..=end];
                Some(if line[..start].ends_with('*') {
                    format!("*{form}")
                } else {
                    form.to_string()
                })
            })
            .collect()
    }

    /// Cada língua tem as mesmas chaves, na mesma ordem, em `main.ftl` e em `ui.ftl`.
    #[test]
    fn locales_agree_on_keys() {
        for (name, main) in [("pt-BR", PT_BR), ("es-MX", ES_MX)] {
            assert_eq!(keys(main), keys(EN), "{name} main.ftl");
        }
        for (name, ui) in [("pt-BR", BASE_UI_PT_BR), ("es-MX", BASE_UI_ES_MX)] {
            assert_eq!(keys(ui), keys(BASE_UI_EN), "{name} ui.ftl");
        }
    }

    /// Cada mensagem usa as mesmas variáveis (`$x`) nas três línguas; o espanhol tem também as
    /// mesmas formas de plural do inglês (os `[one]`/`[other]` que o Fluent escolhe).
    #[test]
    fn locales_agree_on_placeables() {
        let base_main: std::collections::HashMap<_, _> = messages(EN).into_iter().collect();
        let base_ui: std::collections::HashMap<_, _> = messages(BASE_UI_EN).into_iter().collect();
        for (name, source, base) in [
            ("pt-BR", PT_BR, &base_main),
            ("es-MX", ES_MX, &base_main),
            ("pt-BR", BASE_UI_PT_BR, &base_ui),
            ("es-MX", BASE_UI_ES_MX, &base_ui),
        ] {
            for (key, value) in messages(source) {
                let expected = base.get(key).unwrap_or_else(|| panic!("{name}: {key}"));
                assert_eq!(variables(&value), variables(expected), "{name} {key}");
            }
        }
        for (name, source) in [("es-MX", ES_MX), ("es-MX", BASE_UI_ES_MX)] {
            let base = if source == ES_MX {
                &base_main
            } else {
                &base_ui
            };
            for (key, value) in messages(source) {
                let expected = base.get(key).unwrap();
                assert_eq!(variants(&value), variants(expected), "{name} {key}");
            }
        }
    }

    #[test]
    fn missing_key_returns_the_key() {
        assert_eq!(I18n::new("en").tr("nao-existe", &[]), "nao-existe");
    }

    #[test]
    fn new_languages_and_automatic_resolution() {
        for (lang, want) in [
            ("zh_CN.UTF-8", "zh-CN"),
            ("zh-Hans", "zh-CN"),
            ("hi_IN", "hi"),
            ("ar_EG.UTF-8", "ar"),
            ("fr_FR.UTF-8", "fr"),
            ("ru_RU.UTF-8", "ru"),
            ("nah_MX", "nah"),
            ("yua_MX", "yua"),
            ("mix_MX", "mix"),
            ("tzo_MX", "tzo"),
            ("de_DE", "en"),
        ] {
            assert_eq!(language(lang), want, "{lang}");
        }
        for locale in LOCALES {
            assert!(is_locale(locale), "{locale}");
        }
        // Sem arquivo baixado, o idioma novo cai no inglês embutido.
        let empty = tempfile::tempdir().unwrap();
        let paths = Paths::for_test(empty.path());
        let fallback = I18n::for_locale(&paths, "fr");
        assert_eq!(fallback.locale(), "en", "francês ainda não baixado");
        assert_eq!(fallback.tr("window-about", &[]), "About");
        // Com o arquivo baixado, ele é usado e a troca de idioma é vista por todos os clones.
        let original = std::fs::read_to_string(
            std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../locales/fr/main.ftl"),
        )
        .unwrap();
        let dir = locale_dir(&paths, "fr");
        std::fs::create_dir_all(&dir).unwrap();
        std::fs::write(dir.join("main.ftl"), original).unwrap();
        std::fs::write(dir.join("ui.ftl"), "about-name = gdrive-desktop-linux\n").unwrap();
        std::fs::write(dir.join("gerasync.ftl"), "").unwrap();
        let shared = fallback.clone();
        assert_eq!(shared.set_locale(&paths, "fr"), "fr");
        assert_eq!(shared.locale(), "fr");
        assert_ne!(shared.tr("window-about", &[]), "About");
    }

    #[test]
    fn automatic_and_explicit_language_come_from_preferences() {
        let tmp = tempfile::tempdir().unwrap();
        let paths = Paths::for_test(tmp.path());
        assert_eq!(desired_locale(&paths, "fr_FR.UTF-8"), "fr");
        crate::config::save_user_preference(&paths, "Language", toml::Value::String("nah".into()))
            .unwrap();
        assert_eq!(desired_locale(&paths, "fr_FR.UTF-8"), "nah");
        let none = I18n::from_paths(&paths, "es_MX.UTF-8");
        assert_eq!(none.locale(), "en", "nah ainda não baixado");
        crate::config::set_user_preferences(&paths, &[("Language".into(), None)]).unwrap();
        assert_eq!(desired_locale(&paths, "pt_BR.UTF-8"), "pt-BR");
        assert_eq!(I18n::from_paths(&paths, "pt_BR.UTF-8").locale(), "pt-BR");
    }

    #[test]
    fn all_repository_locales_agree_on_keys_and_placeables() {
        let root = std::path::Path::new(env!("CARGO_MANIFEST_DIR")).join("../../locales");
        let read = |locale: &str, file: &str| -> String {
            std::fs::read_to_string(root.join(locale).join(file))
                .unwrap_or_else(|e| panic!("{locale}/{file}: {e}"))
        };
        let en_main = read("en", "main.ftl");
        let en_ui = read("en", "ui.ftl");
        let en_brand = read("en", "gerasync.ftl");
        let base_main: std::collections::HashMap<_, _> = messages(&en_main).into_iter().collect();
        let base_ui: std::collections::HashMap<_, _> = messages(&en_ui).into_iter().collect();
        let base_brand: std::collections::HashMap<_, _> = messages(&en_brand).into_iter().collect();
        for locale in LOCALES {
            let main = read(locale, "main.ftl");
            let ui = read(locale, "ui.ftl");
            let brand = read(locale, "gerasync.ftl");
            assert_eq!(keys(&main), keys(&en_main), "{locale} main.ftl keys");
            assert_eq!(keys(&ui), keys(&en_ui), "{locale} ui.ftl keys");
            assert_eq!(keys(&brand), keys(&en_brand), "{locale} gerasync.ftl keys");
            // A sintaxe do Fluent (o `i18n.js` lê o `ui.ftl` cru, mas o Fluent do Rust e a
            // validação do download usam o mesmo parser).
            for (file, source) in [
                ("main.ftl", &main),
                ("ui.ftl", &ui),
                ("gerasync.ftl", &brand),
            ] {
                if let Err((_, errors)) = FluentResource::try_new(source.clone()) {
                    panic!("{locale} {file}: Fluent inválido: {errors:?}");
                }
            }
            assert!(
                build_bundle(
                    locale,
                    &Sources {
                        main: main.clone(),
                        ui: ui.clone(),
                        brand: brand.clone(),
                    }
                )
                .is_some(),
                "{locale}: não montou o bundle"
            );
            for (file, source, base) in [
                ("main.ftl", &main, &base_main),
                ("ui.ftl", &ui, &base_ui),
                ("gerasync.ftl", &brand, &base_brand),
            ] {
                for (key, value) in messages(source) {
                    let expected = base
                        .get(key)
                        .unwrap_or_else(|| panic!("{locale} {file}: {key}"));
                    let (mut got, mut want) = (variables(&value), variables(expected));
                    got.sort();
                    want.sort();
                    assert_eq!(got, want, "{locale} {file} {key}");
                }
            }
            // As variantes de plural e os marcadores de seleção são os mesmos do inglês: o
            // `i18n.js` e o Fluent escolhem a forma certa em todas as línguas.
            for (file, source, base) in [
                ("main.ftl", &main, &base_main),
                ("ui.ftl", &ui, &base_ui),
                ("gerasync.ftl", &brand, &base_brand),
            ] {
                for (key, value) in messages(source) {
                    let expected = base.get(key).unwrap();
                    assert_eq!(
                        variants(&value),
                        variants(expected),
                        "{locale} {file} {key}"
                    );
                }
            }
        }
    }

    /// Servidor HTTP mínimo numa thread do runtime: responde os arquivos de `files` por caminho.
    async fn serve(files: &'static [(&'static str, &'static str)], requests: usize) -> String {
        use tokio::io::{AsyncReadExt, AsyncWriteExt};
        let listener = tokio::net::TcpListener::bind("127.0.0.1:0").await.unwrap();
        let addr = listener.local_addr().unwrap();
        tokio::spawn(async move {
            for _ in 0..requests {
                let Ok((mut socket, _)) = listener.accept().await else {
                    break;
                };
                let mut buf = [0u8; 4096];
                let n = socket.read(&mut buf).await.unwrap_or(0);
                let request = String::from_utf8_lossy(&buf[..n]);
                let path = request.split_whitespace().nth(1).unwrap_or("/");
                if let Some((_, body)) = files.iter().find(|(p, _)| *p == path) {
                    let reply = format!(
                        "HTTP/1.1 200 OK\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
                        body.len()
                    );
                    let _ = socket.write_all(reply.as_bytes()).await;
                } else {
                    let _ = socket
                        .write_all(b"HTTP/1.1 404 Not Found\r\nContent-Length: 0\r\nConnection: close\r\n\r\n")
                        .await;
                }
            }
        });
        format!("http://{addr}/locales")
    }

    #[tokio::test]
    async fn downloadable_locale_is_fetched_validated_cached_and_loaded() {
        let files: &'static [(&'static str, &'static str)] = &[
            ("/locales/fr/main.ftl", "hello = bonjour\n"),
            ("/locales/fr/ui.ftl", "about-name = gdrive-desktop-linux\n"),
            ("/locales/fr/gerasync.ftl", "# GeraSync\n"),
        ];
        let base = serve(files, 3).await;
        let tmp = tempfile::tempdir().unwrap();
        let paths = Paths::for_test(tmp.path());

        ensure_locale_at(&paths, "fr", false, &base).await.unwrap();

        assert!(locale_installed(&paths, "fr"));
        assert!(locale_installed(&paths, "fr"));
        let i18n = I18n::for_locale(&paths, "fr");
        assert_eq!(i18n.locale(), "fr");
        assert_eq!(i18n.tr("hello", &[]), "bonjour");
        let (locale, source) = ui_locale_and_source("fr", &paths);
        assert_eq!(locale, "fr");
        assert!(source.contains("about-name = gdrive-desktop-linux"));
        // O arquivo guardado é usado sem pedir de novo a rede (o servidor só atendeu 3 pedidos).
        ensure_locale_at(&paths, "fr", false, "http://127.0.0.1:1/nada")
            .await
            .unwrap();
        // Um download inválido não substitui o idioma que já está guardado.
        ensure_locale_at(&paths, "fr", true, "http://127.0.0.1:1/nada")
            .await
            .unwrap();
        assert_eq!(I18n::for_locale(&paths, "fr").tr("hello", &[]), "bonjour");
    }

    #[tokio::test]
    async fn broken_or_missing_download_is_an_error_without_cache() {
        let files: &'static [(&'static str, &'static str)] = &[
            ("/locales/fr/main.ftl", "chave sem valor\n"),
            ("/locales/fr/ui.ftl", "about-name = gdrive-desktop-linux\n"),
            ("/locales/fr/gerasync.ftl", "# GeraSync\n"),
        ];
        let base = serve(files, 3).await;
        let tmp = tempfile::tempdir().unwrap();
        let paths = Paths::for_test(tmp.path());
        assert!(ensure_locale_at(&paths, "fr", false, &base).await.is_err());
        assert!(!locale_installed(&paths, "fr"));
        assert_eq!(I18n::for_locale(&paths, "fr").locale(), "en");
    }

    #[test]
    fn only_the_three_historic_locales_are_embedded() {
        assert_eq!(EMBEDDED_LOCALES, ["pt-BR", "es-MX", "en"]);
        assert_eq!(
            LOCALES.len(),
            EMBEDDED_LOCALES.len() + DOWNLOADABLE_LOCALES.len()
        );
        for locale in DOWNLOADABLE_LOCALES {
            assert!(embedded_sources(locale).is_none(), "{locale}");
            assert!(is_downloadable(locale), "{locale}");
        }
        for locale in EMBEDDED_LOCALES {
            assert!(embedded_sources(locale).is_some(), "{locale}");
        }
        assert_eq!(LOCALES.len(), 12);
    }
}
