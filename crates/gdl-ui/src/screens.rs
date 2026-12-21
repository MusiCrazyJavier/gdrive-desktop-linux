//! As telas da janela: cada uma abre numa janela própria, reaproveitada se já estiver aberta.

#[derive(Debug, PartialEq)]
pub struct Screen {
    /// O nome em `--open`, em `Ui.Open` e na query `?screen=` (e o rótulo da janela).
    pub name: &'static str,
    pub width: f64,
    pub height: f64,
    /// Janela flutuante: sem decoração, centralizada, por cima das outras e fora da barra de
    /// tarefas (a pesquisa rápida).
    pub floating: bool,
}

const fn screen(name: &'static str, width: f64, height: f64) -> Screen {
    Screen {
        name,
        width,
        height,
        floating: false,
    }
}

pub const SCREENS: [Screen; 9] = [
    screen(HOME, 900.0, 640.0),
    // Com `add` (outra conta) ou `resume:<e-mail>` (a conta que precisa entrar de novo).
    screen("onboarding", 560.0, 640.0),
    // Com a seção (`preferences:offline`, `preferences:folder:<caminho>`…); as antigas telas
    // independentes (erros, off-line, notificações e drives compartilhados) caem aqui.
    screen("preferences", 900.0, 640.0),
    Screen {
        floating: true,
        ..screen("search", 640.0, 460.0)
    },
    screen("feedback", 520.0, 600.0),
    screen("uninstall", 520.0, 480.0),
    // As três abrem com o id do item (`share:<conta>/<id>`).
    screen("share", 520.0, 640.0),
    screen("versions", 560.0, 480.0),
    screen("shortcut", 480.0, 560.0),
];

impl Screen {
    /// A chave do título da janela no `main.ftl`.
    pub fn title_key(&self) -> String {
        format!("window-{}", self.name)
    }
}

/// A janela principal (a que abre sem pedido e quando a bandeja já está aberta).
pub const HOME: &str = "home";

pub fn find(name: &str) -> Result<&'static Screen, String> {
    SCREENS
        .iter()
        .find(|s| s.name == name)
        .ok_or_else(|| format!("tela desconhecida: {name}"))
}

/// Um pedido de tela, `tela` ou `tela:argumento` (o item da janela "Compartilhar", por exemplo).
/// Os nomes das telas não têm `:`. As telas antigas que viraram seções das Preferências são
/// redirecionadas para lá (os acessos antigos da bandeja, do menu e da CLI continuam valendo).
pub fn request(text: &str) -> Result<(&'static Screen, Option<String>), String> {
    let (name, arg) = text
        .split_once(':')
        .map_or((text, None), |(name, arg)| (name, Some(arg)));
    let preferences = |section: String| Ok((find("preferences")?, Some(section)));
    match name {
        "errors" if arg.is_none() => preferences("errors".into()),
        "offline" if arg.is_none() => preferences("offline".into()),
        "notification-settings" if arg.is_none() => preferences("notification-settings".into()),
        "about" if arg.is_none() => preferences("about".into()),
        "shared-drives" => preferences(match arg {
            Some(account) => format!("shared-drives:{account}"),
            None => "shared-drives".into(),
        }),
        _ => Ok((find(name)?, arg.map(str::to_owned))),
    }
}

/// O pedido de tela da linha de comando (`--open <tela>[:argumento]`), já conferido; sem pedido,
/// a principal. Com `--dbus` (a ativação pelo D-Bus, que chega com o pedido de tela logo depois),
/// nenhum.
pub fn from_args(args: impl IntoIterator<Item = String>) -> Result<Option<String>, String> {
    let mut args = args.into_iter();
    let mut screen = Some(HOME.to_owned());
    while let Some(arg) = args.next() {
        match arg.as_str() {
            "--open" => {
                let text = args.next().ok_or("--open sem tela")?;
                request(&text)?;
                screen = Some(text);
            }
            "--dbus" => screen = None,
            other => return Err(format!("argumento desconhecido: {other}")),
        }
    }
    Ok(screen)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn args(list: &[&str]) -> Vec<String> {
        list.iter().map(|s| s.to_string()).collect()
    }

    #[test]
    fn open_argument_picks_the_screen() {
        assert_eq!(from_args(args(&[])).unwrap().unwrap(), "home");
        assert_eq!(
            from_args(args(&["--open", "about"])).unwrap().unwrap(),
            "about"
        );
        assert!(from_args(args(&["--open", "x"])).is_err());
        assert!(from_args(args(&["--open"])).is_err());
        assert!(from_args(args(&["--outro"])).is_err());
    }

    #[test]
    fn a_request_can_carry_an_argument() {
        let (screen, arg) = request("share:1AbC:x").unwrap();
        assert_eq!((screen.name, arg.as_deref()), ("share", Some("1AbC:x")));
        assert_eq!(
            request("feedback").unwrap(),
            (find("feedback").unwrap(), None)
        );
        assert!(request("x:1").is_err());
        assert_eq!(
            from_args(args(&["--open", "versions:9"])),
            Ok(Some("versions:9".into()))
        );
    }

    #[test]
    fn old_standalone_screens_redirect_to_preferences_sections() {
        for (old, section) in [
            ("errors", "errors"),
            ("offline", "offline"),
            ("notification-settings", "notification-settings"),
            ("about", "about"),
            ("shared-drives", "shared-drives"),
        ] {
            let (screen, arg) = request(old).unwrap();
            assert_eq!(
                (screen.name, arg.as_deref()),
                ("preferences", Some(section))
            );
        }
        let (screen, arg) = request("shared-drives:ana@example.com/new").unwrap();
        assert_eq!(
            (screen.name, arg.as_deref()),
            ("preferences", Some("shared-drives:ana@example.com/new"))
        );
    }

    #[test]
    fn dbus_activation_opens_nothing_by_itself() {
        assert_eq!(from_args(args(&["--dbus"])), Ok(None));
    }

    #[test]
    fn only_search_floats() {
        let floating: Vec<_> = SCREENS
            .iter()
            .filter(|s| s.floating)
            .map(|s| s.name)
            .collect();
        assert_eq!(floating, ["search"]);
    }

    #[test]
    fn every_screen_has_a_title() {
        let i18n = gdl_common::i18n::I18n::new("pt_BR");
        for screen in &SCREENS {
            assert_ne!(i18n.tr(&screen.title_key(), &[]), screen.title_key());
        }
    }
}
