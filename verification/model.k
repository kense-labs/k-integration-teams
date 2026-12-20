import std;
import integration_teams from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let urls = ["https://t.io/w", "http://t.io/w"];
    let szs = [0, 100, 28672, 28673];
    let sts = [200, 429];
    for ui in 2 {
        for si in 4 {
            for hi in 2 {
                let r = integration_teams::notify_team(urls[ui], szs[si], false, sts[hi], 11);
                let ok_in = ui == 0 && szs[si] >= 1 && szs[si] <= 28672;
                let exp = ok_in && sts[hi] == 200;
                let post = if exp {
                    r.rc == 0 && r.retry_after_sec == 0
                } else if ok_in && sts[hi] == 429 {
                    r.rc == 3 && r.retry_after_sec == 11
                } else {
                    r.rc != 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
