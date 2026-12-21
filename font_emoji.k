namespace font_emoji;

import std;
import .internal.font_emoji_core;

struct EmojiRender {
    ok:           bool = false,
    rc:           i64  = 0,
    layers_drawn: i64  = 0,
    blend_ops:    i64  = 0,
}

inline fn emoji_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_color_glyph_spec"; }
    if rc == 2 { return "palette_index_out_of_bounds"; }
    return "unknown_error";
}

inline fn render_layers(layer_count: i64, palette_size: i64, palette_idx: i64) -> EmojiRender {
    if layer_count <= 0 || layer_count > 32 || palette_size <= 0 || palette_idx < 0 {
        return EmojiRender { ok: false, rc: 1, .. };
    }
    if palette_idx >= palette_size {
        return EmojiRender { ok: false, rc: 2, .. };
    }
    return EmojiRender { ok: true, rc: 0, layers_drawn: layer_count, blend_ops: font_emoji_core::layer_cost(layer_count) };
}
