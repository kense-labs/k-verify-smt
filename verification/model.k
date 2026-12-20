import std;
import verify_smt from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for oi in 0..4 {
        for vi in 0..3 {
            for ci in 0..2 {
                let op = if oi == 0 { "=" } else if oi == 1 { "<=" } else if oi == 2 { ">" } else { "!=" };
                let v = if vi == 0 { "x" } else if vi == 1 { "1bad" } else { "" };
                let c = if ci == 0 { 5 } else { -2 };
                let exp = oi < 3 && vi == 0;
                let r = verify_smt::emit_formula(op, v, c);
                let post = if exp {
                    r.rc == 0 && starts_with(r.expr[..], "(assert (") && ends_with(r.expr[..], "))")
                } else {
                    r.rc > 0 && r.expr.len == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
