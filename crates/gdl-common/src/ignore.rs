//! Regras de exclusão no estilo `.gitignore` para as pastas sincronizadas.
//!
//! Cada linha é um padrão; linhas em branco e começadas por `#` são comentários. `!` no início
//! reabilita o que um padrão anterior excluiu. Um `/` no fim exclui só pastas; um `/` no início
//! (ou no meio) ancora o padrão à raiz do par; sem `/`, o padrão vale para nomes em qualquer
//! profundidade. `*`, `?`, `[abc]`/`[!abc]` valem dentro de um componente e `**` atravessa
//! componentes inteiros (`**/temp`, `a/**/b`, `cache/**`).

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct IgnoreRules {
    rules: Vec<Rule>,
}

#[derive(Debug, Clone, PartialEq, Eq)]
struct Rule {
    components: Vec<Component>,
    negated: bool,
    dir_only: bool,
    anchored: bool,
}

#[derive(Debug, Clone, PartialEq, Eq)]
struct Component {
    tokens: Vec<Token>,
    double_star: bool,
}

#[derive(Debug, Clone, PartialEq, Eq)]
enum Token {
    Literal(char),
    AnyChar,
    Star,
    Class {
        negated: bool,
        items: Vec<ClassItem>,
    },
}

#[derive(Debug, Clone, PartialEq, Eq)]
enum ClassItem {
    Char(char),
    Range(char, char),
}

impl IgnoreRules {
    /// Compila os padrões, ignorando linhas vazias e comentários. Um padrão inválido nunca vira
    /// erro: os caracteres que não formam uma classe são tratados como literais.
    pub fn new(patterns: &[String]) -> IgnoreRules {
        let rules = patterns
            .iter()
            .filter_map(|line| Rule::parse(line))
            .collect();
        IgnoreRules { rules }
    }

    pub fn is_empty(&self) -> bool {
        self.rules.is_empty()
    }

    /// `rel` (relativo à raiz do par, com `/`) deve ficar fora da sincronização? `is_dir` diz se
    /// o próprio caminho é uma pasta (para padrões terminados em `/`).
    pub fn ignored(&self, rel: &str, is_dir: bool) -> bool {
        let rel = rel.trim_matches('/');
        if rel.is_empty() || self.rules.is_empty() {
            return false;
        }
        let parts: Vec<&str> = rel.split('/').filter(|p| !p.is_empty()).collect();
        if parts.is_empty() {
            return false;
        }
        // Uma pasta excluída exclui o que está abaixo; `!` não reabilita filho de pasta
        // excluída, como no git (é preciso reabilitar a pasta também).
        for depth in 1..parts.len() {
            if self.matches(&parts[..depth], true) {
                return true;
            }
        }
        self.matches(&parts, is_dir)
    }

    fn matches(&self, parts: &[&str], is_dir: bool) -> bool {
        let mut ignored = false;
        for rule in &self.rules {
            if rule.dir_only && !is_dir {
                continue;
            }
            let matched = if rule.anchored {
                match_components(&rule.components, parts)
            } else if rule.components[0].double_star {
                // `**` sem barra vale para qualquer nome, em qualquer profundidade.
                parts.last().is_some()
            } else {
                parts
                    .last()
                    .is_some_and(|name| match_component(&rule.components[0], name))
            };
            if matched {
                ignored = !rule.negated;
            }
        }
        ignored
    }
}

impl Rule {
    fn parse(raw: &str) -> Option<Rule> {
        let line = raw.trim();
        if line.is_empty() || line.starts_with('#') {
            return None;
        }
        let (negated, mut pattern) = match line.strip_prefix('!') {
            Some(rest) => (true, rest.trim_start()),
            None => (false, line),
        };
        if pattern.starts_with(r"\#") || pattern.starts_with(r"\!") {
            pattern = pattern.trim_start_matches('\\');
        }
        let dir_only = pattern.ends_with('/');
        if dir_only {
            pattern = pattern.trim_end_matches('/');
        }
        if pattern.is_empty() {
            return None;
        }
        let anchored = pattern.starts_with('/') || pattern.contains('/');
        let pattern = pattern.strip_prefix('/').unwrap_or(pattern);
        let components: Vec<Component> = pattern
            .split('/')
            .filter(|part| !part.is_empty() && *part != ".")
            .map(Component::parse)
            .collect();
        if components.is_empty() {
            return None;
        }
        Some(Rule {
            components,
            negated,
            dir_only,
            anchored,
        })
    }
}

impl Component {
    fn parse(text: &str) -> Component {
        if text == "**" {
            return Component {
                tokens: Vec::new(),
                double_star: true,
            };
        }
        let chars: Vec<char> = text.chars().collect();
        let mut tokens = Vec::new();
        let mut i = 0;
        while i < chars.len() {
            match chars[i] {
                '*' => {
                    while i + 1 < chars.len() && chars[i + 1] == '*' {
                        i += 1;
                    }
                    if !matches!(tokens.last(), Some(Token::Star)) {
                        tokens.push(Token::Star);
                    }
                }
                '?' => tokens.push(Token::AnyChar),
                '[' => {
                    if let Some((token, end)) = parse_class(&chars, i) {
                        tokens.push(token);
                        i = end;
                    } else {
                        tokens.push(Token::Literal('['));
                    }
                }
                '\\' if i + 1 < chars.len() => {
                    i += 1;
                    tokens.push(Token::Literal(chars[i]));
                }
                c => tokens.push(Token::Literal(c)),
            }
            i += 1;
        }
        Component {
            tokens,
            double_star: false,
        }
    }
}

/// Lê `[...]` a partir de `start`; devolve o token e o índice do `]`.
fn parse_class(chars: &[char], start: usize) -> Option<(Token, usize)> {
    let mut i = start + 1;
    if i >= chars.len() {
        return None;
    }
    let mut negated = false;
    if matches!(chars[i], '!' | '^') {
        negated = true;
        i += 1;
    }
    let mut items = Vec::new();
    let mut first = true;
    while i < chars.len() {
        if chars[i] == ']' && !first {
            return Some((Token::Class { negated, items }, i));
        }
        first = false;
        let c = if chars[i] == '\\' && i + 1 < chars.len() {
            i += 1;
            chars[i]
        } else {
            chars[i]
        };
        if i + 2 < chars.len() && chars[i + 1] == '-' && chars[i + 2] != ']' {
            let end = if chars[i + 2] == '\\' && i + 3 < chars.len() {
                i += 1;
                chars[i + 2]
            } else {
                chars[i + 2]
            };
            items.push(ClassItem::Range(c, end));
            i += 1;
        } else {
            items.push(ClassItem::Char(c));
        }
        i += 1;
    }
    None
}

fn match_components(pattern: &[Component], path: &[&str]) -> bool {
    let Some((first, rest)) = pattern.split_first() else {
        return path.is_empty();
    };
    if first.double_star {
        if rest.is_empty() {
            // `pasta/**` casa o conteúdo, não a própria pasta.
            return !path.is_empty();
        }
        if match_components(rest, path) {
            return true;
        }
        return !path.is_empty() && match_components(pattern, &path[1..]);
    }
    let Some((segment, tail)) = path.split_first() else {
        return false;
    };
    match_component(first, segment) && match_components(rest, tail)
}

fn match_component(component: &Component, text: &str) -> bool {
    let chars: Vec<char> = text.chars().collect();
    match_tokens(&component.tokens, &chars)
}

fn match_tokens(tokens: &[Token], text: &[char]) -> bool {
    let Some((token, rest)) = tokens.split_first() else {
        return text.is_empty();
    };
    match token {
        Token::Star => {
            for skip in 0..=text.len() {
                if match_tokens(rest, &text[skip..]) {
                    return true;
                }
            }
            false
        }
        Token::AnyChar => !text.is_empty() && match_tokens(rest, &text[1..]),
        Token::Literal(expected) => {
            text.first() == Some(expected) && match_tokens(rest, &text[1..])
        }
        Token::Class { negated, items } => {
            let Some(&c) = text.first() else {
                return false;
            };
            let inside = items.iter().any(|item| match item {
                ClassItem::Char(x) => *x == c,
                ClassItem::Range(lo, hi) => *lo <= c && c <= *hi,
            });
            (inside != *negated) && match_tokens(rest, &text[1..])
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rules(lines: &[&str]) -> IgnoreRules {
        IgnoreRules::new(&lines.iter().map(|s| (*s).to_owned()).collect::<Vec<_>>())
    }

    #[test]
    fn comments_and_blank_lines_do_nothing() {
        let r = rules(&["", "  # comentário", "   "]);
        assert!(r.is_empty());
        assert!(!r.ignored("qualquer.txt", false));
    }

    #[test]
    fn name_without_slash_matches_any_depth() {
        let r = rules(&["*.log", "node_modules/"]);
        assert!(r.ignored("app.log", false));
        assert!(r.ignored("logs/antigo/app.log", false));
        assert!(!r.ignored("app.log.txt", false));
        assert!(r.ignored("node_modules", true));
        assert!(r.ignored("web/node_modules", true));
        assert!(r.ignored("web/node_modules/pacote/index.js", false));
        assert!(!r.ignored("node_modules", false), "arquivo não casa pasta/");
    }

    #[test]
    fn anchored_matches_only_from_root() {
        let r = rules(&["/build", "doc/notes.md"]);
        assert!(r.ignored("build", true));
        assert!(r.ignored("build/a.o", false));
        assert!(!r.ignored("sub/build", true));
        assert!(r.ignored("doc/notes.md", false));
        assert!(!r.ignored("x/doc/notes.md", false));
    }

    #[test]
    fn negation_lets_a_later_rule_win() {
        let r = rules(&["*.log", "!importante.log", "logs/", "!logs/guardar.log"]);
        assert!(!r.ignored("importante.log", false));
        assert!(!r.ignored("a/importante.log", false));
        assert!(r.ignored("outro.log", false));
        assert!(r.ignored("logs", true));
        assert!(
            r.ignored("logs/guardar.log", false),
            "não se reabre filho de pasta excluída sem reabrir a pasta"
        );
        let r = rules(&["logs/", "!logs/", "!logs/guardar.log"]);
        assert!(!r.ignored("logs/guardar.log", false));
    }

    #[test]
    fn stars_question_and_classes_stay_inside_a_component() {
        let r = rules(&["foto-??.png", "[ab]ase.txt", "[!0-9]*.tmp", "rel?.pdf"]);
        assert!(r.ignored("foto-12.png", false));
        assert!(!r.ignored("foto-123.png", false));
        assert!(r.ignored("base.txt", false));
        assert!(r.ignored("aase.txt", false));
        assert!(!r.ignored("case.txt", false));
        assert!(r.ignored("x.tmp", false));
        assert!(!r.ignored("1x.tmp", false));
        assert!(r.ignored("rel1.pdf", false));
        assert!(!r.ignored("rel1.pdfx", false));
        let slash = rules(&["a*.pdf"]);
        assert!(
            !slash.ignored("a/x.pdf", false),
            "o * não atravessa a barra"
        );
    }

    #[test]
    fn double_star_crosses_directories() {
        let r = rules(&["**/temp", "a/**/b", "cache/**", "**"]);
        assert!(r.ignored("temp", false));
        assert!(r.ignored("x/y/temp", false));
        assert!(r.ignored("a/b", false));
        assert!(r.ignored("a/x/y/b", false));
        assert!(r.ignored("cache/a/b", false));
        let only = rules(&["cache/**"]);
        assert!(!only.ignored("cache", true));
        assert!(only.ignored("cache/a", false));
        assert!(only.ignored("cache/a/b", false));
        assert!(!only.ignored("cachex/a", false));
    }

    #[test]
    fn double_star_alone_matches_everything_and_directory_only_every_dir() {
        let all = rules(&["**"]);
        assert!(all.ignored("a.txt", false));
        assert!(all.ignored("x/y/a.txt", false));
        assert!(all.ignored("pasta", true));
        let dirs = rules(&["**/"]);
        assert!(dirs.ignored("pasta", true));
        assert!(dirs.ignored("x/pasta", true));
        assert!(!dirs.ignored("pasta", false), "arquivo comum não é pasta");
    }

    /// Teste sintético: padrões e caminhos aleatórios (com sintaxe quebrada de propósito) não
    /// podem entrar em pânico nem mudar de resposta entre chamadas iguais.
    #[test]
    fn random_patterns_and_paths_never_panic() {
        let mut state = 0x9e37_79b9_7f4a_7c15u64;
        let mut next = move || {
            state = state
                .wrapping_mul(6364136223846793005)
                .wrapping_add(1442695040888963407);
            (state >> 33) as u32
        };
        let pattern_chars: Vec<char> = "ab./*?[]!-\\# &".chars().collect();
        let path_chars: Vec<char> = "ab./-_ á".chars().collect();
        for _ in 0..300 {
            let plen = (next() % 28) as usize;
            let pattern: String = (0..plen)
                .map(|_| pattern_chars[(next() as usize) % pattern_chars.len()])
                .collect();
            let rules = IgnoreRules::new(std::slice::from_ref(&pattern));
            for _ in 0..40 {
                let rlen = (next() % 32) as usize;
                let rel: String = (0..rlen)
                    .map(|_| path_chars[(next() as usize) % path_chars.len()])
                    .collect();
                let is_dir = next() & 1 == 1;
                let first = rules.ignored(&rel, is_dir);
                let second = rules.ignored(&rel, is_dir);
                assert_eq!(first, second, "padrão {pattern:?}, caminho {rel:?}");
            }
        }
    }

    #[test]
    fn escaped_characters_are_literal() {
        let r = rules(&[r"\#copia.txt", r"a\*b.txt", r"\[x\].txt"]);
        assert!(r.ignored("#copia.txt", false));
        assert!(r.ignored("a*b.txt", false));
        assert!(!r.ignored("axb.txt", false));
        assert!(r.ignored("[x].txt", false));
    }
}
