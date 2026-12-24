//! Relógio em milissegundos desde 1970 (UTC), o formato usado no banco e na API.

use time::OffsetDateTime;
use time::UtcOffset;
use time::format_description::well_known::Rfc3339;
use time::macros::format_description;

pub fn now_ms() -> i64 {
    let since_epoch = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .unwrap_or_default();
    since_epoch.as_millis() as i64
}

/// A data em UTC; datas fora do alcance do relógio viram a época.
fn utc(ms: i64) -> OffsetDateTime {
    time::OffsetDateTime::from_unix_timestamp_nanos(i128::from(ms) * 1_000_000)
        .unwrap_or(OffsetDateTime::UNIX_EPOCH)
}

/// A data no fuso local; sem fuso detectável, UTC.
fn local(ms: i64) -> OffsetDateTime {
    let offset = UtcOffset::current_local_offset().unwrap_or(UtcOffset::UTC);
    utc(ms).to_offset(offset)
}

/// Data no formato da Drive API (RFC 3339, UTC, com milissegundos).
pub fn rfc3339(ms: i64) -> String {
    utc(ms)
        .format(&Rfc3339)
        .unwrap_or_else(|_| "1970-01-01T00:00:00.000Z".into())
}

/// Data e hora locais no formato `AAAA-MM-DD HHMMSS`, que cabe num nome de arquivo.
pub fn local_stamp(ms: i64) -> String {
    local(ms)
        .format(format_description!(
            "[year]-[month]-[day] [hour][minute][second]"
        ))
        .unwrap_or_default()
}

/// Data e hora locais no formato `AAAA-MM-DD HHhMM`, para nomes em conflito.
pub fn local_conflict_stamp(ms: i64) -> String {
    local(ms)
        .format(format_description!("[year]-[month]-[day] [hour]h[minute]"))
        .unwrap_or_default()
}

/// Data e hora locais no formato ISO local, para o `.trashinfo`.
pub fn local_iso_seconds(ms: i64) -> String {
    local(ms)
        .format(format_description!(
            "[year]-[month]-[day]T[hour]:[minute]:[second]"
        ))
        .unwrap_or_default()
}

/// Lê uma data RFC 3339 da API, em ms desde 1970.
pub fn parse_rfc3339(text: &str) -> Option<i64> {
    let parsed = OffsetDateTime::parse(text, &Rfc3339).ok()?;
    i64::try_from(parsed.unix_timestamp_nanos() / 1_000_000).ok()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn local_stamp_has_date_and_time_without_colons() {
        let stamp = local_stamp(now_ms());
        assert_eq!(stamp.len(), "2026-10-25 134640".len(), "{stamp}");
        assert!(!stamp.contains(':'));
    }

    #[test]
    fn rfc3339_round_trips_milliseconds() {
        let ms = 1_761_400_000_123;
        assert_eq!(rfc3339(ms), "2025-10-25T13:46:40.123Z");
        assert_eq!(parse_rfc3339(&rfc3339(ms)), Some(ms));
        assert_eq!(parse_rfc3339("ontem"), None);
    }
}
