namespace embedded_telemetry_core;

import std;

fn channel_ok(ch: i64) -> bool {
    return ch >= 1 && ch <= 15;
}
