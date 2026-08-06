#version 450

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float time;
};

layout(location = 0) in vec2 qt_TexCoord;

layout(location = 0) out vec4 fragColor;




void main()
{
    vec2 uv = qt_TexCoord;

    vec2 center1 = vec2(0.3, 0.4);

    vec2 center2 = vec2(0.8, 0.7);

    center1.x += sin(time * 0.2) * 0.05;

    center2.y += cos(time * 0.2) * 0.05;

    float dist1 = distance(uv, center1);

    float dist2 = distance(uv, center2);

    float glow1 = smoothstep(
                0.8,
                0.0,
                dist1
    );

    float glow2 = smoothstep(
                0.6,
                0.0,
                dist2

    );

    vec3 background = vec3(
                0.01,
                0.015,
                0.025
    );

    vec3 blue = vec3(
                0.05,
                0.15,
                0.35
    );

    vec3 purple = vec3(
                0.25,
                0.08,
                0.35
    );

    vec3 color = background;

    color += blue * glow1;

    color += purple * glow2;

    fragColor = vec4(color, 1.0);
}