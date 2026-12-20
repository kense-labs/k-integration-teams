namespace integration_teams_core;
import std;

fn valid_teams_url(u: const u8[:]) -> bool {
    return u.len >= 9 && u[..8] == "https://";
}
