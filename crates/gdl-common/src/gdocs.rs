//! Tipos de Documento Google, a extensão do arquivo-ponteiro de cada um e a conversão para
//! formatos editáveis (Microsoft Office ou OpenDocument).

const GOOGLE_APPS: &str = "application/vnd.google-apps.";

/// Formato local dos Documentos Google quando a conversão está ligada.
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub enum Conversion {
    /// Mantém os ponteiros (`.gdoc`, `.gsheet`, `.gslides`), como sempre.
    #[default]
    Off,
    /// Microsoft Office: `.docx`, `.xlsx`, `.pptx`.
    Office,
    /// OpenDocument: `.odt`, `.ods`, `.odp`.
    OpenDocument,
}

/// Extensão local e MIME de exportação/importação de um Documento Google convertido.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ConversionTarget {
    pub extension: &'static str,
    pub mime: &'static str,
}

impl Conversion {
    /// Valores aceitos na preferência `DocsConversion` (ausente é desligada).
    pub const PREF_VALUES: [&'static str; 2] = ["office", "opendocument"];

    /// Lê o valor da preferência; desconhecido ou ausente fica desligado.
    pub fn from_pref(value: Option<&str>) -> Conversion {
        match value {
            Some("office") => Conversion::Office,
            Some("opendocument") => Conversion::OpenDocument,
            _ => Conversion::Off,
        }
    }

    /// O valor da preferência (`None` para desligada).
    pub fn pref_value(self) -> Option<&'static str> {
        match self {
            Conversion::Off => None,
            Conversion::Office => Some("office"),
            Conversion::OpenDocument => Some("opendocument"),
        }
    }

    /// Extensão e MIME do formato editável para `mime`; só Documentos, Planilhas e
    /// Apresentações têm conversão.
    pub fn target(self, mime: &str) -> Option<ConversionTarget> {
        let (extension, mime) = match (self, mime) {
            (Conversion::Office, "application/vnd.google-apps.document") => (
                "docx",
                "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
            ),
            (Conversion::Office, "application/vnd.google-apps.spreadsheet") => (
                "xlsx",
                "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
            ),
            (Conversion::Office, "application/vnd.google-apps.presentation") => (
                "pptx",
                "application/vnd.openxmlformats-officedocument.presentationml.presentation",
            ),
            (Conversion::OpenDocument, "application/vnd.google-apps.document") => {
                ("odt", "application/vnd.oasis.opendocument.text")
            }
            (Conversion::OpenDocument, "application/vnd.google-apps.spreadsheet") => {
                ("ods", "application/vnd.oasis.opendocument.spreadsheet")
            }
            (Conversion::OpenDocument, "application/vnd.google-apps.presentation") => {
                ("odp", "application/vnd.oasis.opendocument.presentation")
            }
            _ => return None,
        };
        Some(ConversionTarget { extension, mime })
    }
}

/// Tipo do Documento Google (o que vem depois de `application/vnd.google-apps.`) e a extensão
/// do ponteiro local.
const POINTERS: [(&str, &str); 9] = [
    ("document", "gdoc"),
    ("spreadsheet", "gsheet"),
    ("presentation", "gslides"),
    ("form", "gform"),
    ("drawing", "gdraw"),
    ("map", "gmap"),
    ("site", "gsite"),
    ("script", "gscript"),
    ("jam", "gjam"),
];

/// Extensão dos tipos sem extensão própria.
const OTHER_POINTER: &str = "glink";

/// Extensão do ponteiro local de um Documento Google; `None` para pastas, atalhos e arquivos
/// comuns. Tipos sem extensão própria viram `.glink`.
pub fn pointer_extension(mime: &str) -> Option<&'static str> {
    let kind = mime.strip_prefix(GOOGLE_APPS)?;
    if matches!(kind, "folder" | "shortcut") {
        return None;
    }
    Some(
        POINTERS
            .iter()
            .find(|(k, _)| *k == kind)
            .map_or(OTHER_POINTER, |(_, ext)| ext),
    )
}

/// `ext` (sem o ponto) é a extensão de um ponteiro de Documento Google.
pub fn is_pointer_extension(ext: &str) -> bool {
    ext == OTHER_POINTER || POINTERS.iter().any(|(_, e)| *e == ext)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Valores de `attr="…"` em `text`, na ordem.
    fn attr_values<'a>(text: &'a str, attr: &str) -> Vec<&'a str> {
        text.split(&format!("{attr}=\""))
            .skip(1)
            .map(|rest| rest.split('"').next().unwrap())
            .collect()
    }

    /// Os tipos MIME registrados no sistema, e os que o manipulador `.desktop` abre, cobrem toda
    /// extensão que o motor cria, e nada além dela.
    #[test]
    fn packaged_mime_types_match_pointer_extensions() {
        let xml = include_str!("../../../packaging/mime/gdrive-desktop-linux.xml");
        let desktop = include_str!(
            "../../../packaging/desktop/io.github.junior9283.GDriveDesktopLinux.OpenPointer.desktop"
        );
        let globs: Vec<&str> = attr_values(xml, "glob pattern")
            .into_iter()
            .map(|g| g.trim_start_matches("*."))
            .collect();
        let mut expected: Vec<&str> = POINTERS.iter().map(|(_, ext)| *ext).collect();
        expected.push(OTHER_POINTER);
        let handled = desktop
            .lines()
            .find_map(|l| l.strip_prefix("MimeType="))
            .unwrap();

        assert_eq!(globs, expected);
        assert!(globs.iter().all(|ext| is_pointer_extension(ext)));
        let registered = attr_values(xml, "mime-type type");
        assert_eq!(
            handled.trim_end_matches(';').split(';').collect::<Vec<_>>(),
            registered
        );
    }

    #[test]
    fn conversion_maps_only_docs_sheets_slides() {
        let office = Conversion::Office;
        assert_eq!(
            office.target("application/vnd.google-apps.document"),
            Some(ConversionTarget {
                extension: "docx",
                mime: "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
            })
        );
        assert_eq!(
            office
                .target("application/vnd.google-apps.spreadsheet")
                .unwrap()
                .extension,
            "xlsx"
        );
        assert_eq!(
            office
                .target("application/vnd.google-apps.presentation")
                .unwrap()
                .extension,
            "pptx"
        );
        let odf = Conversion::OpenDocument;
        for (name, ext) in [
            ("document", "odt"),
            ("spreadsheet", "ods"),
            ("presentation", "odp"),
        ] {
            assert_eq!(
                odf.target(&format!("application/vnd.google-apps.{name}"))
                    .unwrap()
                    .extension,
                ext
            );
        }
        for other in [
            "application/vnd.google-apps.form",
            "application/vnd.google-apps.drawing",
            "application/vnd.google-apps.folder",
            "application/pdf",
            "text/plain",
        ] {
            assert_eq!(office.target(other), None, "{other}");
            assert_eq!(odf.target(other), None, "{other}");
        }
        assert_eq!(
            Conversion::Off.target("application/vnd.google-apps.document"),
            None
        );
    }

    #[test]
    fn conversion_preference_round_trips() {
        assert_eq!(Conversion::from_pref(None), Conversion::Off);
        for value in ["", "off", "pdf", "Office"] {
            assert_eq!(
                Conversion::from_pref(Some(value)),
                Conversion::Off,
                "{value}"
            );
        }
        for (value, conversion) in [
            ("office", Conversion::Office),
            ("opendocument", Conversion::OpenDocument),
        ] {
            assert_eq!(Conversion::from_pref(Some(value)), conversion);
            assert_eq!(conversion.pref_value(), Some(value));
            assert!(Conversion::PREF_VALUES.contains(&value));
        }
        assert_eq!(Conversion::Off.pref_value(), None);
    }
}
