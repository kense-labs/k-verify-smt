import std;
import verify_smt from "..";

fn main() {
    let r1 = verify_smt::emit_formula("<=", "x_1", 10);
    assert(r1.ok && r1.expr[..] == "(assert (<= x_1 10))");
    let r2 = verify_smt::emit_formula(">=", "y", -3);
    assert(r2.ok && r2.expr[..] == "(assert (>= y (- 3)))");

    let bad = verify_smt::emit_formula("!=", "x", 0);
    assert(!bad.ok && bad.rc == 2);
    assert(verify_smt::smt_diagnostic(bad.rc) == "unsupported_smt_operator");
    assert(verify_smt::smt_diagnostic(99) == "unknown_error");
    let e1 = verify_smt::emit_formula("<=", "", 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
