#language slang 2026
import kitty_custom_shader_types;

static const float REACTION = 0.0;
static const float COMPACT = 0.0;

public float4 fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    return float4(REACTION / 3.0, t.animation_progress, COMPACT, 1.0);
}
