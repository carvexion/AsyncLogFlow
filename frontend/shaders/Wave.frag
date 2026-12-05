#version 450

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf
{
    mat4 qt_Matrix;
    float qt_Opacity;
    float time;
    float aspect;
};

const int   ROWS = 64;      // рядов-контуров
const float COLS = 170.0;   // точек в ряду

// холмы: x (0..1 по ширине), z (0 далеко .. 1 близко), ширина по x, высота
const int HILLS = 7;
const vec4 hills[HILLS] = vec4[](
    vec4(0.45, 0.25, 0.20, 1.00),   // большой дальний посередине
    vec4(0.08, 0.35, 0.14, 0.55),   // дальний слева
    vec4(0.92, 0.40, 0.13, 0.65),   // дальний справа
    vec4(0.20, 0.60, 0.16, 0.90),   // средний слева
    vec4(0.76, 0.68, 0.15, 0.80),   // средний справа
    vec4(0.55, 0.88, 0.17, 0.50),   // ближний
    vec4(0.18, 0.95, 0.12, 0.35)    // ближний слева
);

float hash(float n)  { return fract(sin(n * 127.1) * 43758.5453); }
float hash2(vec2 p)  { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }

float terrain(float x, float z)
{
    float h = 0.0;
    for (int i = 0; i < HILLS; ++i)
    {
        vec4 hl = hills[i];
        float fi = float(i);

        // холмы заметно плывут вбок и по глубине
        float cx = hl.x + 0.10 * sin(time * 0.50 + fi * 1.7);
        float cz = hl.y + 0.07 * sin(time * 0.40 + fi * 2.1);

        // высота пульсирует
        float amp = hl.w * (0.75 + 0.25 * sin(time * 0.80 + fi * 2.3));

        float dx = (x - cx) / hl.z;
        float dz = (z - cz) / 0.16;
        h += amp * exp(-(dx * dx + dz * dz));
    }

    // бегущая рябь поверх рельефа
    h += 0.07 * sin(x * 14.0 - time * 1.6 + z * 9.0);

    return max(h, 0.0);
}

void main()
{
    vec2 uv = qt_TexCoord0;
    float alpha = 0.0;

    for (int j = 0; j < ROWS; ++j)
    {
        float z = float(j) / float(ROWS - 1);

        float shift = hash(float(j));
        float ci = floor(uv.x * COLS + shift);
        float cx = (ci + 0.5 - shift) / COLS;

        float h = terrain(cx, z);

        float y = 0.45 + 0.50 * pow(z, 1.2) - h * 0.22 * (0.4 + 0.8 * z);

        vec2 d = vec2((uv.x - cx) * aspect, uv.y - y);
        float r = 0.0022 + 0.0020 * z;
        float m = 1.0 - smoothstep(r * 0.4, r, length(d));

        float tw = 0.35 + 0.65 * hash2(vec2(ci, float(j)));
        float depth = mix(0.15, 0.9, z);
        float peak = 0.55 + 0.45 * clamp(h, 0.0, 1.0);   // вершины ярче

        alpha = max(alpha, m * tw * depth * peak);
    }

    alpha *= smoothstep(0.0, 0.08, uv.x) * (1.0 - smoothstep(0.92, 1.0, uv.x));
    alpha *= smoothstep(0.0, 0.20, uv.y);
    alpha *= 1.0 - smoothstep(0.92, 1.0, uv.y);

    vec3 color = vec3(0.38, 0.28, 0.95);
    fragColor = vec4(color * alpha, alpha) * qt_Opacity;
}