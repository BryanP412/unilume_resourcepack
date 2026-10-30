#version 330

uniform sampler2D InSampler;

in vec2 texCoord;

out vec4 fragColor;

void main() {
    vec2 uv = texCoord * 1;
    uv.x = 1.0 - uv.x;

    fragColor = texture(InSampler, uv);
}