namespace pixels_edge;

import std;
import .internal.pixels_edge_core;

struct EdgeResult {
    ok:        bool = false,
    rc:        i64  = 0,
    magnitude: i64  = 0,
    is_edge:   bool = false,
}

inline fn edge_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_3x3_patch"; }
    if rc == 2 { return "negative_threshold"; }
    return "unknown_error";
}

inline fn detect_edges(patch: const i64[:], threshold: i64) -> EdgeResult {
    if patch.len != 9 {
        return EdgeResult { ok: false, rc: 1, .. };
    }
    if threshold < 0 || threshold > 4096 {
        return EdgeResult { ok: false, rc: 2, .. };
    }
    let mag = pixels_edge_core::sobel_mag(patch);
    var edge = false;
    if mag >= threshold {
        edge = true;
    }
    return EdgeResult { ok: true, rc: 0, magnitude: mag, is_edge: edge };
}
