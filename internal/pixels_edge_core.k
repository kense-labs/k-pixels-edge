namespace pixels_edge_core;

import std;

inline fn sobel_mag(p: const i64[:]) -> i64 {
    let gx = -p[0] + p[2] - 2 * p[3] + 2 * p[5] - p[6] + p[8];
    let gy = -p[0] - 2 * p[1] - p[2] + p[6] + 2 * p[7] + p[8];
    return abs(gx) + abs(gy);
}
