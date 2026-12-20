import std;
import sim_debug from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let bs:   i64[4] = [-1, 1, 4, 8];
    let buds: i64[2] = [32, 64];
    for bi in 0..4 {
        for li in 0..2 {
            let b = bs[bi];
            let bud = buds[li];
            var d = sim_debug::DebugDrawSpec { boxes: b, spheres: 0, rays: 0, line_budget: bud };
            let res = sim_debug::draw_bounds(d);
            let exp = (b >= 0) && (b * 12 <= bud);
            let post = if exp {
                res.rc == 0 && res.emitted_lines == b * 12
            } else {
                res.rc > 0 && res.emitted_lines == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
