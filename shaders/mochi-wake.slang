#language slang 2026
import kitty_custom_shader_types;

static const bool SAVE_STATE = false;
static const float WAKE_SECONDS = 0.64;

public float4 fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    if (SAVE_STATE) return t.a.Sample(float2(0.5, 0.0));
    if (d.active_window_alternate_screen > 0.5) return float4(0.0, 0.0, 0.0, 1.0);

    float sinceInput = t.animation_progress * 12.0;
    float age = d.active_window_command_state_age;
    float idleAge = age < 0.0 ? sinceInput : min(sinceInput, age);
    float asleep = (1.0 - d.active_window_command_running) * smoothstep(8.0, 9.0, idleAge);

    // Red is the sleep pose, green is wake time remaining, blue is the pose at wake-up.
    float4 previous = t.persist.Sample(float2(0.0));
    if (d.frame_counter == 0 || previous.a < 0.5) previous = float4(0.0);
    float remaining = max(0.0, previous.g - d.time_since_last_render / WAKE_SECONDS);
    float startPose = previous.b;
    if (asleep <= 0.0 && previous.r > 0.0 && previous.g <= 0.0) {
        remaining = 1.0;
        startPose = previous.r;
    }
    return float4(asleep, remaining, startPose, 1.0);
}
