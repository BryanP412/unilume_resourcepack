#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D InSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

const float DISTORTION = 0.28;

void main() {
    vec2 uv = vec2(texCoord.x, 1.0 - texCoord.y);
    vec2 resolution = vec2(textureSize(InSampler, 0));
    vec2 aspect = vec2(resolution.x / resolution.y, 1.0);
    vec2 centered = (uv - 0.5) * 2.0 * aspect;

    float radiusSquared = dot(centered, centered);
    vec2 distorted = centered / (1.0 + DISTORTION * radiusSquared);
    vec2 sampleUv = distorted / (2.0 * aspect) + 0.5;
    sampleUv = clamp(sampleUv, 0.0, 1.0);

    fragColor = vec4(texture(InSampler, sampleUv).rgb, 1.0);
}
