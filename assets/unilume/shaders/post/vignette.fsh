#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D InSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    vec2 uv = vec2(texCoord.x, 1.0 - texCoord.y);
    vec2 centered = (uv - 0.5) * 2.0;
    float edge = smoothstep(0.35, 1.0, length(centered));
    float shade = 1.0 - edge * 0.65;

    vec4 color = texture(InSampler, uv);
    fragColor = vec4(color.rgb * shade, 1.0);
}
