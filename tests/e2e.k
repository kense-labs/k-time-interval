import std;
import time_interval from "..";
fn main() {
    let a = time_interval::Span { begin_ms: -1000, end_ms: 1000 }; let b = time_interval::Span { begin_ms: -1, end_ms: 1 }; var out = time_interval::Span { .. };
    assert(time_interval::intersect(a, b, out) == 0 && out.begin_ms == -1 && out.end_ms == 1);
    assert(time_interval::interval_diagnostic(time_interval::shift(a, 9223372036854775807, out)) == "out of range" && out.end_ms == 1);
    var leap = time_interval::Span { .. }; assert(time_interval::shift(a, 951782400000, leap) == 0 && leap.begin_ms == 951782399000);
    var parts: time_interval::Span[>..] = []; assert(time_interval::subtract(a, b, parts) == 0 && parts.len == 2 && parts[0].end_ms == -1 && parts[1].begin_ms == 1);
    let bad = time_interval::Span { begin_ms: 0, end_ms: 253402300800001 };
    assert(time_interval::subtract(a, bad, parts) == 1 && parts.len == 2);
    assert(time_interval::intersect(b, a, leap) == 0 && leap.begin_ms == out.begin_ms && leap.end_ms == out.end_ms);
    print("E2E OK");
}
