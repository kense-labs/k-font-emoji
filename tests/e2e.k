import std;
import font_emoji from "..";

fn main() {
    let r = font_emoji::render_layers(4, 16, 3);
    assert(r.ok && r.layers_drawn == 4 && r.blend_ops == 16);

    let oob = font_emoji::render_layers(4, 4, 4);
    assert(!oob.ok && oob.rc == 2);
    assert(font_emoji::emoji_diagnostic(oob.rc) == "palette_index_out_of_bounds");

    let one = font_emoji::render_layers(1, 2, 0);
    assert(one.ok && one.layers_drawn == 1);
    print("E2E OK");
}
