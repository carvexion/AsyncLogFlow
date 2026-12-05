#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float time;
};

void main()
{
    vec2 uv = qt_TexCoord0;

    vec2 center = vec2(0.5, 0.5);

    vec2 p = uv - center;

    float distanceToCenter = length(p) * 2;

    vec3 midnightBlue = vec3(5.0 / 255.0, 7.0 / 255.0, 25.0 / 255.0);

    vec3 purple = vec3(100.0 / 255.0, 30.0 / 255.0, 255.0 / 255.0);

    float x = fract(0.15 + time * 0.12);

    float horizontal = step(x, uv.x) * step(uv.x, x + 0.08);

    float vertical = step(0.30, uv.y) * step(uv.y, 0.31);

    fragColor = vec4(midnightBlue, 1.0) * qt_Opacity;
}
