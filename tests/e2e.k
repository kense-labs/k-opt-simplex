import std;
import math;
import opt_simplex from "..";

fn main() {
    // max 3x + 2y s.t. x + y <= 4, x <= 2 -> opt at (2,2), obj=10
    let a1 = [1.0, 1.0];
    let a2 = [1.0, 0.0];
    let b = [4.0, 2.0];
    let r = opt_simplex::optimize_linear(3.0, 2.0, a1[..], a2[..], b[..], 10.0);
    assert(r.ok && abs(r.x1 - 2.0) < 1.0e-9 && abs(r.x2 - 2.0) < 1.0e-9 && abs(r.objective - 10.0) < 1.0e-9);

    // Contradictory constraints: x + y <= -1 with x,y >= 0
    let b_bad = [-1.0, 2.0];
    let bad = opt_simplex::optimize_linear(3.0, 2.0, a1[..], a2[..], b_bad[..], 10.0);
    assert(!bad.ok && bad.rc == 2);
    assert(opt_simplex::simplex_diagnostic(bad.rc) == "infeasible linear program");
    print("E2E OK");
}
