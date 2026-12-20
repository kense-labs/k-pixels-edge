import std;
import pixels_edge from "..";

fn main() {
    let step: i64[9] = [0, 0, 100, 0, 0, 100, 0, 0, 100];
    let r = pixels_edge::detect_edges(step[..], 400);
    assert(r.ok && r.rc == 0 && r.magnitude == 400 && r.is_edge);

    let e = pixels_edge::detect_edges(step[..], -1);
    assert(!e.ok && e.rc == 2);
    assert(pixels_edge::edge_diagnostic(e.rc) == "negative_threshold");

    let flat: i64[9] = [50, 50, 50, 50, 50, 50, 50, 50, 50];
    let r2 = pixels_edge::detect_edges(flat[..], 10);
    assert(r2.ok && r2.magnitude == 0 && !r2.is_edge);
    assert(pixels_edge::edge_diagnostic(0) == "ok");
    assert(pixels_edge::edge_diagnostic(1) == "invalid_3x3_patch");
    assert(pixels_edge::edge_diagnostic(2) == "negative_threshold");
    assert(pixels_edge::edge_diagnostic(99) == "unknown_error");
    let cov_s: i64[2] = [1, 2];
    let cov_e1 = pixels_edge::detect_edges(cov_s[..], 10);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
