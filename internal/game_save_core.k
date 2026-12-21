namespace game_save_core;

import std;

inline fn save_checksum(ver: i64, score: i64) -> i64 {
    return (ver * 97 + score * 31 + 13) % 100000;
}
