#version 330

uniform sampler2D In;

in vec2 texCoord;

out vec4 fragColor;

void main() {
    // White background
    vec4 color = vec4(1.0);

    // Circle
    vec2 center = vec2(0.5, 0.5);
    float radius = 0.15;

    float distance = length(texCoord - center);

    if (distance < radius) {
        color = vec4(0.0);
    }

    // Stem
    if (texCoord.x > 0.495 && texCoord.x < 0.505 &&
        texCoord.y > 0.62 && texCoord.y < 0.72) {
        color = vec4(0.0);
    }

    fragColor = color;
}