//! Os textos das telas: o `ui.ftl` do idioma efetivo, cru, para o `i18n.js` ler e formatar.

use gdl_common::paths::Paths;
use serde::Serialize;

/// O que o comando `strings` entrega à tela.
#[derive(Debug, Clone, Serialize)]
pub struct UiStrings {
    /// O idioma (`pt-BR`, `en`, `es-MX`, `zh-CN`…), para o `Intl` do JavaScript.
    pub locale: String,
    /// O arquivo `ui.ftl` desse idioma.
    pub source: String,
    /// GeraSync: o Client ID vem embutido, e o primeiro uso não pede um.
    pub official: bool,
}

impl UiStrings {
    /// `lang` no formato de `LANG`, sem consultar a preferência; lê os arquivos baixados dos
    /// diretórios XDG de quem chama.
    pub fn new(lang: &str) -> UiStrings {
        let locale = gdl_common::i18n::language(lang);
        UiStrings::for_locale(locale, &Paths::from_env())
    }

    /// O `ui.ftl` do idioma canônico `locale` (ou o inglês se o baixado ainda não existe).
    pub fn for_locale(locale: &str, paths: &Paths) -> UiStrings {
        let (locale, source) = gdl_common::i18n::ui_locale_and_source(locale, paths);
        UiStrings {
            locale,
            source,
            official: gdl_common::brand::OFFICIAL,
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn strings_tell_the_screens_the_flavor() {
        let json = serde_json::to_value(UiStrings::new("en")).unwrap();
        assert_eq!(json["official"], gdl_common::brand::OFFICIAL);
    }

    #[test]
    fn strings_follow_the_system_language() {
        let tmp = tempfile::tempdir().unwrap();
        let paths = Paths::for_test(tmp.path());
        let pt = UiStrings::for_locale("pt-BR", &paths);
        assert_eq!(pt.locale, "pt-BR");
        assert!(pt.source.contains("about-version = Versão"));
        assert_eq!(UiStrings::for_locale("de", &paths).locale, "en");
        let es = UiStrings::for_locale("es-MX", &paths);
        assert_eq!(es.locale, "es-MX");
        assert!(es.source.contains("about-version = Versión"));
        assert_eq!(UiStrings::for_locale("zh-CN", &paths).locale, "en");
        // Um baixado só aparece depois de estar em `<data_dir>/locales/<código>`.
        let dir = paths.data_dir.join("locales/zh-CN");
        std::fs::create_dir_all(&dir).unwrap();
        for file in ["main.ftl", "ui.ftl", "gerasync.ftl"] {
            let source = std::path::Path::new(env!("CARGO_MANIFEST_DIR"))
                .join("../../locales/zh-CN")
                .join(file);
            std::fs::copy(source, dir.join(file)).unwrap();
        }
        let zh = UiStrings::for_locale("zh-CN", &paths);
        assert_eq!(zh.locale, "zh-CN");
        assert!(zh.source.contains("about-name ="), "{}", zh.source);
    }
}
