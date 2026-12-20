import std;
import embedded_telemetry from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let chs = [0, 1, 7, 16];
    let ticks = [-1, 0, 12];
    for ci in 0..4 {
        for ti in 0..3 {
            for val in 0..3 {
                let ch = chs[ci];
                let tk = ticks[ti];
                let exp = ch >= 1 && ch <= 15 && tk >= 0;
                let wc = (ch ^ (tk & 255) ^ (val & 255)) & 255;
                let r = embedded_telemetry::encode_sample(ch, tk, val);
                let post = if exp { r.rc == 0 && r.checksum == wc && r.frame_bytes == 8 } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
