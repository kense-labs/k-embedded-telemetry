namespace embedded_telemetry;

import std;
import .internal.embedded_telemetry_core;

struct TelemetryFrame {
    ok:          bool = false,
    rc:          i64  = 0,
    channel:     i64  = 0,
    checksum:    i64  = 0,
    frame_bytes: i64  = 0,
}

inline fn telemetry_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid telemetry channel or negative tick";
}

inline fn encode_sample(ch: i64, tick: i64, val: i64) -> TelemetryFrame {
    if !embedded_telemetry_core::channel_ok(ch) || tick < 0 {
        return TelemetryFrame { ok: false, rc: 1, .. };
    }
    let crc = (ch ^ (tick & 255) ^ (val & 255)) & 255;
    return TelemetryFrame { ok: true, rc: 0, channel: ch, checksum: crc, frame_bytes: 8 };
}
