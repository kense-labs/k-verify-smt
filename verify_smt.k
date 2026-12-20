namespace verify_smt;

import std;
import .internal.verify_smt_core;

struct FormulaOut {
    ok:   bool      = false,
    rc:   i64       = 0,
    expr: u8[..127] = "",
}

fn smt_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_smt_identifier"; }
    if rc == 2 { return "unsupported_smt_operator"; }
    return "unknown_error";
}

fn emit_formula(op: const u8[:], lhs: const u8[:], rhs_const: i64) -> FormulaOut {
    if !verify_smt_core::valid_ident(lhs) {
        return FormulaOut { ok: false, rc: 1, .. };
    }
    if !verify_smt_core::valid_op(op) {
        return FormulaOut { ok: false, rc: 2, .. };
    }
    var buf: u8[>..] = [];
    buf.append("(assert (");
    buf.append(op);
    buf.push(32);
    buf.append(lhs);
    buf.push(32);
    if rhs_const < 0 {
        buf.append("(- ");
        buf.append(str(-rhs_const)[..]);
        buf.push(41);
    } else {
        buf.append(str(rhs_const)[..]);
    }
    buf.append("))");
    var out = FormulaOut { ok: true, rc: 0, .. };
    out.expr = buf[..];
    return out;
}
