#version 450

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf
{
    mat4 qt_Matrix;
    float qt_Opacity;
    vec2 textureSize;
    float blurRadius;
};

layout(binding = 1) uniform sampler2D sourceTexture;




void main()
{
    vec2 uv = qt_TexCoord0;

    vec2 texelSize = 1.0 / textureSize;

    float weights[5] = float[](
            0.06136,
            0.24477,
            0.38774,
            0.24477,
            0.06136
        );

    vec4 color = vec4(0.0);

    for(int i = -2; i <= 2; ++i)
    {
        vec2 offset = vec2(float(i) * texelSize.x * blurRadius, 0.0);

        color += texture(sourceTexture, uv + offset)
                * weights[i + 2];
    }

    fragColor = color * qt_Opacity;
}