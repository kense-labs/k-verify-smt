namespace verify_smt_core;

import std;

inline fn valid_ident(s: const u8[:]) -> bool {
    if s.len == 0 || s.len > 24 { return false; }
    for i in 0..s.len {
        let b = s[i];
        let ok = (b >= 97 && b <= 122) || (b >= 65 && b <= 90) || (b >= 48 && b <= 57 && i > 0) || b == 95;
        if !ok { return false; }
    }
    return true;
}

inline fn valid_op(op: const u8[:]) -> bool {
    return op == "=" || op == "<=" || op == "<" || op == ">=" || op == ">";
}
