import std;
import sim_debug from "..";

fn main() {
    var d = sim_debug::DebugDrawSpec { boxes: 2, spheres: 1, rays: 4, line_budget: 64 };
    let r = sim_debug::draw_bounds(d);
    assert(r.ok && r.emitted_lines == 52);

    var over = sim_debug::DebugDrawSpec { boxes: 4, spheres: 1, rays: 0, line_budget: 64 };
    let e = sim_debug::draw_bounds(over);
    assert(!e.ok && e.rc == 2);
    assert(sim_debug::debug_diagnostic(e.rc) == "debug_line_budget_exceeded");
    print("E2E OK");
}
