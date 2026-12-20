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
    assert(font_emoji::emoji_diagnostic(0) == "ok");
    assert(font_emoji::emoji_diagnostic(1) == "invalid_color_glyph_spec");
    assert(font_emoji::emoji_diagnostic(2) == "palette_index_out_of_bounds");
    assert(font_emoji::emoji_diagnostic(99) == "unknown_error");
    let cov_r_1 = font_emoji::render_layers(0, 16, 3);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
