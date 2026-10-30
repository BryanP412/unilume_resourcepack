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

float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

void main() {
    vec2 uv = vec2(texCoord.x, 1.0 - texCoord.y);
    vec2 texel = 1.0 / vec2(textureSize(InSampler, 0));
    float t = GameTime * 240.0;

    float row = floor(uv.y * 180.0);
    float rowSeed = hash12(vec2(row, floor(t * 24.0)));
    float burst = step(0.84, hash12(vec2(floor(t * 18.0), rowSeed * 91.7)));

    float offset = (rowSeed - 0.5) * (0.004 + burst * 0.05);
    float tear = step(0.965, fract(t * 1.6 + uv.y * 11.0));
    offset += (hash12(vec2(row, floor(t * 72.0))) - 0.5) * tear * 0.14;

    uv.x += offset;

    vec2 uvR = clamp(uv + vec2(texel.x * (1.0 + burst * 6.0), 0.0), 0.0, 1.0);
    vec2 uvG = clamp(uv, 0.0, 1.0);
    vec2 uvB = clamp(uv - vec2(texel.x * (1.0 + burst * 5.0), 0.0), 0.0, 1.0);

    vec3 color;
    color.r = texture(InSampler, uvR).r;
    color.g = texture(InSampler, uvG).g;
    color.b = texture(InSampler, uvB).b;

    float scanline = 0.92 + 0.08 * sin((uv.y * ScreenSize.y) * 3.14159);
    float noise = hash12(floor(uv * (ScreenSize * 0.5)) + t);
    color *= scanline;
    color += (noise - 0.5) * 0.08;

    if (burst > 0.5) {
        color = mix(color, color.bgr, 0.18);
    }

    fragColor = vec4(color, 1.0);
}
