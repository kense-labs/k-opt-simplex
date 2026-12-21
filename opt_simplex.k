namespace opt_simplex;

import std;
import math;
import .internal.opt_simplex_core;

struct LpSolution {
    ok:        bool = false,
    rc:        i64  = 0,
    x1:        f64  = 0.0,
    x2:        f64  = 0.0,
    objective: f64  = 0.0,
}

inline fn simplex_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid constraint count"; }
    return "infeasible linear program";
}

// Maximizes c1*x1 + c2*x2 s.t. a1[i]*x1 + a2[i]*x2 <= b[i], 0 <= x1, x2 <= upper
inline fn optimize_linear(c1: f64, c2: f64, a1: const f64[:], a2: const f64[:], b: const f64[:], upper: f64) -> LpSolution {
    let m = a1.len;
    if m < 1 || m > 6 || a2.len != m || b.len != m || upper <= 0.0 {
        return LpSolution { ok: false, rc: 1, .. };
    }
    // Build full constraint set including box 0 <= x1 <= upper, 0 <= x2 <= upper
    var ca1: f64[10] = [0.0; 10];
    var ca2: f64[10] = [0.0; 10];
    var cb:  f64[10] = [0.0; 10];
    for i in 0..m { ca1[i] = a1[i]; ca2[i] = a2[i]; cb[i] = b[i]; }
    ca1[m] = 1.0; ca2[m] = 0.0; cb[m] = upper;
    ca1[m + 1] = 0.0; ca2[m + 1] = 1.0; cb[m + 1] = upper;
    ca1[m + 2] = -1.0; ca2[m + 2] = 0.0; cb[m + 2] = 0.0;
    ca1[m + 3] = 0.0; ca2[m + 3] = -1.0; cb[m + 3] = 0.0;
    let total = m + 4;

    var any_feasible = false;
    var best_obj = 0.0;
    var best_x = 0.0;
    var best_y = 0.0;
    for i in 0..total {
        for j in (i + 1)..total {
            let det = ca1[i] * ca2[j] - ca2[i] * ca1[j];
            if abs(det) > 1.0e-12 {
                let x = (cb[i] * ca2[j] - ca2[i] * cb[j]) / det;
                let y = (ca1[i] * cb[j] - cb[i] * ca1[j]) / det;
                if opt_simplex_core::is_feasible(x, y, ca1[..], ca2[..], cb[..], total) {
                    let obj = c1 * x + c2 * y;
                    if !any_feasible || obj > best_obj {
                        any_feasible = true;
                        best_obj = obj;
                        best_x = if x < 0.0 { 0.0 } else { x };
                        best_y = if y < 0.0 { 0.0 } else { y };
                    }
                }
            }
        }
    }
    if !any_feasible {
        return LpSolution { ok: false, rc: 2, .. };
    }
    return LpSolution { ok: true, rc: 0, x1: best_x, x2: best_y, objective: best_obj };
}
