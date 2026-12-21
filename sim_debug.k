namespace sim_debug;

import std;
import .internal.sim_debug_core;

struct DebugDrawSpec {
    boxes:       i64 = 2,
    spheres:     i64 = 1,
    rays:        i64 = 4,
    line_budget: i64 = 64,
}

struct DebugDrawStats {
    ok:            bool = false,
    rc:            i64  = 0,
    emitted_lines: i64  = 0,
}

inline fn debug_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_primitive_count"; }
    if rc == 2 { return "debug_line_budget_exceeded"; }
    return "unknown_error";
}

inline fn draw_bounds(req: DebugDrawSpec&) -> DebugDrawStats {
    if req.boxes < 0 || req.spheres < 0 || req.rays < 0 || req.line_budget <= 0 {
        return DebugDrawStats { ok: false, rc: 1, .. };
    }
    let total_lines = sim_debug_core::count_debug_lines(req.boxes, req.spheres, req.rays);
    if total_lines > req.line_budget {
        return DebugDrawStats { ok: false, rc: 2, .. };
    }
    return DebugDrawStats { ok: true, rc: 0, emitted_lines: total_lines };
}
