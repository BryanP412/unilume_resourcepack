#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D InSampler;

layout(std140) uniform BlitConfig {
    vec4 ColorModulate;
};

layout(location = 0) in vec2 texCoord;

layout(location = 0) out vec4 fragColor;

void main() {
    vec2 flippedCoord = vec2(texCoord.x, 1.0 - texCoord.y);
    fragColor = texture(InSampler, flippedCoord) * ColorModulate;
}
