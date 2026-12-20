import std;
import pixels_edge from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let step:    i64[9] = [0, 0, 100, 0, 0, 100, 0, 0, 100];
    let short_p: i64[4] = [0, 0, 0, 0];
    let ths:     i64[4] = [-1, 200, 400, 500];
    for pi in 0..2 {
        for ti in 0..4 {
            let th = ths[ti];
            let res = if pi == 0 {
                pixels_edge::detect_edges(short_p[..], th)
            } else {
                pixels_edge::detect_edges(step[..], th)
            };
            let exp = (pi == 1) && (th >= 0);
            let post = if exp {
                res.rc == 0 && res.magnitude == 400 && res.is_edge == (400 >= th)
            } else {
                res.rc > 0 && !res.is_edge
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
