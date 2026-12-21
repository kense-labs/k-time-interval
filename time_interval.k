namespace time_interval;
import std;
// Half-open UTC interval in Unix milliseconds, with an exclusive year-10000 sentinel.
struct Span { begin_ms: i64 = 0, end_ms: i64 = 0 }
inline fn interval_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "out of range"; } if rc == 2 { return "reversed"; } return "empty intersection"; }
inline fn validate(a: Span) -> i64 {
    if a.end_ms < -62135596800000 || a.begin_ms > 253402300800000 || a.begin_ms < -62135596800000 || a.end_ms > 253402300800000 { return 1; }
    if a.begin_ms > a.end_ms { return 2; } return 0;
}
inline fn intersect(a: Span, b: Span, out: Span&) -> i64 {
    let x = validate(a); if x != 0 { return x; } let y = validate(b); if y != 0 { return y; }
    let lo = if a.begin_ms > b.begin_ms { a.begin_ms } else { b.begin_ms };
    let hi = if a.end_ms < b.end_ms { a.end_ms } else { b.end_ms };
    if lo >= hi { return 3; } out.begin_ms = lo; out.end_ms = hi; return 0;
}
inline fn shift(a: Span, delta_ms: i64, out: Span&) -> i64 {
    let rc = validate(a); if rc != 0 { return rc; }
    if delta_ms < -62135596800000 - a.begin_ms || delta_ms > 253402300800000 - a.end_ms { return 1; }
    out.begin_ms = a.begin_ms + delta_ms; out.end_ms = a.end_ms + delta_ms; return 0;
}
inline fn subtract(a: Span, b: Span, parts: Span[>..]&) -> i64 {
    var hit = Span { .. }; let rc = intersect(a, b, hit);
    if rc == 3 { if a.begin_ms < a.end_ms { parts.push(a); } return 0; }
    if rc != 0 { return rc; }
    if a.begin_ms < hit.begin_ms { parts.push(Span { begin_ms: a.begin_ms, end_ms: hit.begin_ms }); }
    if hit.end_ms < a.end_ms { parts.push(Span { begin_ms: hit.end_ms, end_ms: a.end_ms }); }
    return 0;
}
