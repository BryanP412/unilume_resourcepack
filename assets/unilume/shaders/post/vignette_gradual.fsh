#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D InSampler;

layout(std140) uniform Globals {
    ivec3 CameraBlockPos;
    float GlintAlpha;
    vec3 CameraOffset;
    float GameTime;
    vec2 ScreenSize;
    int MenuBlurRadius;
    int UseRgss;
};

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

const float RAMP_TICKS = 90.0;
const float PEAK_HOLD_TICKS = 30.0;
const float LOW_HOLD_TICKS = 30.0;
const float CYCLE_TICKS = 240.0;

void main() {
    vec2 uv = vec2(texCoord.x, 1.0 - texCoord.y);
    float worldTicks = GameTime * 24000.0;
    float phase = mod(worldTicks, CYCLE_TICKS);
    float intensity;
    if (phase < RAMP_TICKS) {
        intensity = smoothstep(0.0, RAMP_TICKS, phase);
    } else if (phase < RAMP_TICKS + PEAK_HOLD_TICKS) {
        intensity = 1.0;
    } else if (phase < CYCLE_TICKS - LOW_HOLD_TICKS) {
        float fallPhase = phase - RAMP_TICKS - PEAK_HOLD_TICKS;
        intensity = 1.0 - smoothstep(0.0, RAMP_TICKS, fallPhase);
    } else {
        intensity = 0.0;
    }

    vec2 centered = (uv - 0.5) * 2.0;
    float edge = smoothstep(0.35, 1.0, length(centered));
    float shade = 1.0 - edge * 0.65 * intensity;
    vec3 color = texture(InSampler, uv).rgb;

    fragColor = vec4(color * shade, 1.0);
}
