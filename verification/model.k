import std;
import game_save from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sv in 0..5 {
        for cs_ok in 0..2 {
            let cs = if cs_ok == 1 { game_save::expected_checksum(sv, 100) } else { 0 };
            var h = game_save::SaveHeader { src_ver: sv, target_ver: 3, score: 100, checksum: cs };
            let res = game_save::migrate_save(h);
            let exp = (sv >= 1 && sv <= 3) && (cs_ok == 1);
            let post = if exp {
                res.rc == 0 && res.new_ver == 3 && res.steps_applied == 3 - sv
            } else {
                res.rc > 0 && res.new_ver == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
