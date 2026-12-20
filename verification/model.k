import std;
import font_emoji from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for lc_i in 0..3 {
        for ps_i in 0..2 {
            for pi_i in 0..4 {
                let lc = if lc_i == 0 { 0 } else if lc_i == 1 { 3 } else { 40 };
                let ps = if ps_i == 0 { 0 } else { 4 };
                let pi = if pi_i == 0 { -1 } else if pi_i == 1 { 0 } else if pi_i == 2 { 3 } else { 5 };
                let exp = lc >= 1 && lc <= 32 && ps > 0 && pi >= 0 && pi < ps;
                let r = font_emoji::render_layers(lc, ps, pi);
                let post = if exp {
                    r.rc == 0 && r.layers_drawn == lc && r.blend_ops == lc * 4
                } else {
                    r.rc > 0 && r.layers_drawn == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
