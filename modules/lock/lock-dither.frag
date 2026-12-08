#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float amount;
};

layout(binding = 1) uniform sampler2D source;

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    vec4 c = texture(source, qt_TexCoord0);
    if (qt_TexCoord0.x >= 0.5) {
        c.rgb = mix(c.rgb, vec3(0.0), amount);
        // Signed noise at the final 8-bit output, so the dark side cannot band.
        float n = (hash(floor(gl_FragCoord.xy)) - 0.5) * (1.5 / 255.0);
        c.rgb += vec3(n);
    }
    fragColor = c * qt_Opacity;
}
