namespace game_save;

import std;
import .internal.game_save_core;

struct SaveHeader {
    src_ver:    i64 = 1,
    target_ver: i64 = 3,
    score:      i64 = 100,
    checksum:   i64 = 0,
}

struct MigrateResult {
    ok:            bool = false,
    rc:            i64  = 0,
    new_ver:       i64  = 0,
    steps_applied: i64  = 0,
    new_checksum:  i64  = 0,
}

inline fn save_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_or_downgrade_version"; }
    if rc == 2 { return "save_checksum_mismatch"; }
    return "unknown_error";
}

inline fn expected_checksum(ver: i64, score: i64) -> i64 {
    return game_save_core::save_checksum(ver, score);
}

inline fn migrate_save(req: SaveHeader&) -> MigrateResult {
    if req.src_ver <= 0 || req.src_ver > req.target_ver || req.target_ver > 3 {
        return MigrateResult { ok: false, rc: 1, .. };
    }
    if req.checksum != game_save_core::save_checksum(req.src_ver, req.score) {
        return MigrateResult { ok: false, rc: 2, .. };
    }
    let steps = req.target_ver - req.src_ver;
    return MigrateResult {
        ok:            true,
        rc:            0,
        new_ver:       req.target_ver,
        steps_applied: steps,
        new_checksum:  game_save_core::save_checksum(req.target_ver, req.score),
    };
}
