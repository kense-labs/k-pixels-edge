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
    print("E2E OK");
}
