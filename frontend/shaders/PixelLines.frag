#version 450

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf
{
    mat4 qt_Matrix;
    float qt_Opacity;
    float time;
    vec2 resolution;
};

// ---------- настройки ----------
const int   N            = 42;     // количество сегментов
const float PX           = 3.0;    // размер "большого пикселя" в экранных px
const float GLITCH_RATE  = 0.07;   // шанс глитча у сегмента (на окно ~1.5 c)
const float BAND_RATE    = 0.12;   // шанс глобального сдвига полосы (на окно ~1.2 c)
const float CENTER_DIM   = 0.35;   // яркость в центре (0 = полностью тёмный)
const float SCANLINE     = 0.18;   // сила scanlines (0 = выключены)

const vec3 PURPLE = vec3(0.42, 0.12, 0.95);
const vec3 CYAN   = vec3(0.12, 0.65, 1.00);

float random(float n)
{
    n = fract(n * 0.1031);
    n *= n + 33.33;
    n *= n + n;
    return fract(n);
}

void main()
{
    vec2 uv   = qt_TexCoord0;
    vec2 res  = max(resolution, vec2(1.0));
    vec2 grid = floor(res / PX);
    vec2 p    = floor(uv * grid);          // координата в больших пикселях

    // ---------- глобальный глитч: на миг сдвигаем горизонтальную полосу ----------
    float gWin   = floor(time / 1.2);
    float gPhase = fract(time / 1.2);
    float gOn    = step(1.0 - BAND_RATE, random(gWin * 3.7)) * step(gPhase, 0.12);
    float bandY  = floor(random(gWin + 3.3) * grid.y);
    float inBand = step(abs(p.y - bandY), 2.0) * gOn;
    float bandSh = floor((random(gWin + 9.1) - 0.5) * 24.0);
    p.x = mod(p.x + bandSh * inBand, grid.x);

    vec3  color   = vec3(0.0);
    float alpha   = 0.0;
    float glitchC = 0.0;                   // был ли глитч в этом пикселе

    for (int i = 0; i < N; ++i)
    {
        float seed  = float(i) * 17.31;

        float row = floor(random(seed + 1.7) * grid.y);
        float dy = p.y - row;

        if(dy < -2.5 || dy > 1.5) continue;

        float depth = random(seed + 7.7);
        float dir = random(seed + 4.8) > 0.5 ? 1.0 : -1.0;
        float len = floor(4.0 + random(seed + 2.4) * 16.0);
        float speed = mix(0.02, 0.12, depth) * dir;

        float sWin = floor(time / 1.5 + seed);
        float sPhase = fract(time / 1.5 + seed);
        float sOn = step(1.0 - GLITCH_RATE, random(sWin * 5.3 + seed)) * step(sPhase, 0.18);

        float jump = 0.0, rowJit = 0.0;
        if(sOn > 0.0)
        {
            jump = floor((random(sWin + seed + 2.2) - 0.5) * 20.0);
            rowJit = floor((random(sWin + seed + 6.6) - 0.5) * 3.0);
        }

        float inRow = step(abs(dy - rowJit), 0.5);
        if(inRow < 0.5) continue;

        float head = floor(mod(fract(random(seed) + time * speed) * grid.x + jump, grid.x));

        // расстояние от головы назад (хвост) с переходом через край
        float t = mod((head - p.x) * dir, grid.x);

        float inTail = step(t, len);

        float fade = ceil((1.0 - t / len) * 4.0) / 4.0;         // 4 ступени яркости
        float b    = mix(0.15, 0.5, depth) * fade;
        if (t < 1.0) b = mix(0.4, 0.9, depth);                  // яркая голова

        vec3 c = mix(PURPLE, CYAN, step(0.5, random(seed + 6.3)));

        // во время глитча: ярче и ближе к белому/голубому
        b *= 1.0 + 1.2 * sOn;
        c  = mix(c, vec3(0.8, 0.95, 1.0), 0.6 * sOn);

        float a = inRow * inTail * b;
        color   = max(color, c * a);                            // цвет не превышает alpha
        alpha   = max(alpha, a);
        glitchC = max(glitchC, a * sOn);
    }

    // ---------- scanlines: каждый второй большой пиксель по вертикали чуть тусклее ----------
    float scan = 1.0 - SCANLINE * step(1.0, mod(p.y, 2.0));

    // ---------- затемнение в центре, чтобы не отвлекало от логотипа ----------
    vec2  cc   = (uv - vec2(0.5, 0.45)) * vec2(res.x / res.y, 1.0);
    float vign = mix(CENTER_DIM, 1.0, smoothstep(0.10, 0.60, length(cc)));

    float k = scan * vign;
    color *= k;
    alpha *= k;

    // ---------- едва заметное мерцание всего слоя ----------
    float flick = 0.96 + 0.04 * sin(time * 9.0);
    color *= flick;
    alpha *= flick;

    // premultiplied alpha, как требует Qt Quick
    fragColor = vec4(color, alpha) * qt_Opacity;
}