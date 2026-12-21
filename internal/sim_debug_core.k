namespace sim_debug_core;

import std;

inline fn count_debug_lines(boxes: i64, spheres: i64, rays: i64) -> i64 {
    return boxes * 12 + spheres * 24 + rays;
}
