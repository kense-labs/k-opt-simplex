import std;
import math;
import opt_simplex from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let a1 = [1.0, -1.0];
    let a2 = [1.0, 0.0];
    // Constraints: x+y <= b0, -x <= -min_x (i.e. x >= min_x)
    for b0 in 0..4 {
        for min_x in 0..4 {
            let b = [b0 * 1.0, -(min_x * 1.0)];
            let res = opt_simplex::optimize_linear(3.0, 1.0, a1[..], a2[..], b[..], 10.0);
            let expected = min_x <= b0;
            let post = if expected {
                res.rc == 0 && abs(res.x1 - (b0 * 1.0)) < 1.0e-9 && abs(res.objective - (3 * b0) * 1.0) < 1.0e-9
            } else {
                res.rc == 2
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
