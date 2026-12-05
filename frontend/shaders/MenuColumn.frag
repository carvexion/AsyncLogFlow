#version 450

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf
{
    mat4 qt_Matrix;
    float qt_Opacity;

    lowp vec4 targetColor;
};

layout(binding = 1) uniform sampler2D sourceTexture;

void main()
{
    vec4 texColor = texture(sourceTexture, qt_TexCoord0);

    fragColor = vec4(targetColor.rgb, texColor.a * targetColor.a) * qt_Opacity;
}