#version 330
#extension GL_ARB_separate_shader_objects : require

uniform sampler2D InSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

const float CONTRAST = 2.8;
const float BRIGHTNESS = 0.08;

void main() {
    vec2 uv = vec2(texCoord.x, 1.0 - texCoord.y);
    vec3 color = texture(InSampler, uv).rgb;

    float luminance = dot(color, vec3(0.2126, 0.7152, 0.0722));
    float intenseGray = clamp((luminance - 0.5) * CONTRAST + 0.5 + BRIGHTNESS, 0.0, 1.0);

    fragColor = vec4(vec3(intenseGray), 1.0);
}
