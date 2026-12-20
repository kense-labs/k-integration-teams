import std;
import integration_teams from "..";

fn main() {
    // 01: valid notification at exact 28KB limit & dedup flag
    let r1 = integration_teams::notify_team("https://outlook.office.com/webhook/1", 28672, false, 200, 0);
    assert(r1.ok && !r1.deduped && r1.retry_after_sec == 0);
    let r2 = integration_teams::notify_team("https://outlook.office.com/webhook/1", 512, true, 200, 0);
    assert(r2.ok && r2.deduped);

    // 02: diagnostics for >28KB, 429 throttle, insecure URL
    let e1 = integration_teams::notify_team("https://outlook.office.com/webhook/1", 28673, false, 200, 0);
    assert(!e1.ok && e1.rc == 2 && integration_teams::teams_diagnostic(e1.rc) == "card_payload_exceeds_28kb");
    let e2 = integration_teams::notify_team("https://outlook.office.com/webhook/1", 512, false, 429, 20);
    assert(!e2.ok && e2.rc == 3 && e2.retry_after_sec == 20 && integration_teams::teams_diagnostic(e2.rc) == "teams_throttled_429");
    let e3 = integration_teams::notify_team("http://insecure", 512, false, 200, 0);
    assert(!e3.ok && e3.rc == 1 && integration_teams::teams_diagnostic(e3.rc) == "invalid_teams_webhook_url");

    // 03: minimal 1-byte payload
    assert(integration_teams::notify_team("https://teams.local/w", 1, false, 200, 0).ok);
    // diagnostic coverage
    assert(integration_teams::teams_diagnostic(0) == "ok");
    assert(integration_teams::teams_diagnostic(1) == "invalid_teams_webhook_url");
    assert(integration_teams::teams_diagnostic(2) == "card_payload_exceeds_28kb");
    assert(integration_teams::teams_diagnostic(3) == "teams_throttled_429");
    assert(integration_teams::teams_diagnostic(99) == "unknown_teams_error");
    assert(integration_teams::teams_diagnostic(-1) == "unknown_teams_error");
    print("E2E OK");
}
