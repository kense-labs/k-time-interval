import std;
import time_interval from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for i in 4 { for j in 4 { for u in 4 { for v in 4 {
        let a = time_interval::Span { begin_ms: i - 2, end_ms: j - 2 }; let b = time_interval::Span { begin_ms: u - 2, end_ms: v - 2 };
        var out = time_interval::Span { begin_ms: 9, end_ms: 10 }; let rc = time_interval::intersect(a, b, out);
        var count = 0; var first = 0;
        for t in 3 { if t >= i && t < j && t >= u && t < v { if count == 0 { first = t - 2; } count += 1; } }
        let want = count > 0; var ok = out.begin_ms == 9 && out.end_ms == 10 && rc == (if i > j || u > v { 2 } else { 3 });
        if want { ok = out.begin_ms == first && out.end_ms == first + count; }
        law(k, want, rc == 0, ok); k += 1;
    } } } }
}
