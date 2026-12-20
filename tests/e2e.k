import std;
import embedded_telemetry from "..";

fn main() {
    let f = embedded_telemetry::encode_sample(3, 10, 5); // 3 ^ 10 ^ 5 = 12
    assert(f.ok && f.checksum == 12 && f.frame_bytes == 8);

    let bad = embedded_telemetry::encode_sample(0, 10, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(embedded_telemetry::telemetry_diagnostic(bad.rc) == "invalid telemetry channel or negative tick");
    print("E2E OK");
}
