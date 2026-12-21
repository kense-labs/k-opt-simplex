namespace opt_simplex_core;

import std;

inline fn is_feasible(x: f64, y: f64, a1: const f64[:], a2: const f64[:], b: const f64[:], m: i64) -> bool {
    if x < -1.0e-9 || y < -1.0e-9 { return false; }
    for i in 0..m {
        if a1[i] * x + a2[i] * y > b[i] + 1.0e-9 { return false; }
    }
    return true;
}
