import std;
import game_save from "..";

fn main() {
    let cs = game_save::expected_checksum(1, 250);
    var s = game_save::SaveHeader { src_ver: 1, target_ver: 3, score: 250, checksum: cs };
    let r = game_save::migrate_save(s);
    assert(r.ok && r.new_ver == 3 && r.steps_applied == 2 && r.new_checksum == game_save::expected_checksum(3, 250));

    var down = game_save::SaveHeader { src_ver: 3, target_ver: 2, score: 250, checksum: game_save::expected_checksum(3, 250) };
    let e = game_save::migrate_save(down);
    assert(!e.ok && e.rc == 1);
    assert(game_save::save_diagnostic(e.rc) == "unsupported_or_downgrade_version");
    print("E2E OK");
}
