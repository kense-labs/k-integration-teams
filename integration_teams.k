namespace integration_teams;
import std;
import .internal.integration_teams_core;

struct TeamsNotifyResult {
    ok:              bool = false,
    rc:              i64  = 0,
    deduped:         bool = false,
    retry_after_sec: i64  = 0,
}

inline fn teams_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_teams_webhook_url"; }
    if rc == 2 { return "card_payload_exceeds_28kb"; }
    if rc == 3 { return "teams_throttled_429"; }
    return "unknown_teams_error";
}

inline fn notify_team(
    webhook_url:     const u8[:],
    payload_bytes:   i64,
    duplicate_event: bool,
    http_status:     i64,
    retry_after:     i64,
) -> TeamsNotifyResult {
    if !integration_teams_core::valid_teams_url(webhook_url) {
        return TeamsNotifyResult { ok: false, rc: 1, .. };
    }
    if payload_bytes <= 0 || payload_bytes > 28672 {
        return TeamsNotifyResult { ok: false, rc: 2, .. };
    }
    if http_status == 429 {
        let w = if retry_after > 0 { retry_after } else { 1 };
        return TeamsNotifyResult { ok: false, rc: 3, retry_after_sec: w, .. };
    }
    return TeamsNotifyResult { ok: true, rc: 0, deduped: duplicate_event, retry_after_sec: 0 };
}
