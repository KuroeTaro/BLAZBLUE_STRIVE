// TRM 5UA partical —— 5UA loop_shot 命中附加特效的向外冲粒子(独立副本)
//
// 由 shaders/overdrive_badge_particle.glsl 的爆发段(phase = 1)复制而来, 只保留「从中心向外炸开」这一段,
// 参数见 GAME_SCENE_TRM_5UA_PARTICAL_CONFIG。独立成一份是为了以后只改 5UA 效果时不影响 overdrive 粒子,
// 替换/调参也更方便。
//
// 每个粒子是一个 quad(mesh 里预生成 N 个), 位置/尺寸/拖尾全部在顶点着色器里按
// Index + 当前帧算出来, 片元着色器只负责画「圆头 + 条状拖尾」。
//
// 顶点数据直接复用 LOVE 的默认顶点格式(不自定义 attribute, 11.x / 12.0 行为一致):
//     VertexPosition.xy : quad 的四个角 (0/1, 0/1)
//     VertexTexCoord.x  : 粒子编号(0..N-1)
//
// 时间轴: time = 0 为爆发第一帧; 每颗粒子有随机延迟(delay)与寿命(life),
// 从随机内半径向外飞出, 带拖尾, 末尾淡出。

extern float time;
extern float opacity;
extern vec2 center;
extern float radius;
extern float size_scale;        // 粒子大小倍率
extern float trail_scale;       // 拖尾长度倍率

#define PI 3.14159265358979
#define TAU 6.28318530717959

varying vec2 v_local;     // (沿拖尾方向, 垂直方向), 单位: 设计像素
varying vec3 v_params;    // (核心半径, 拖尾长度, 亮度)

vec4 hash42(vec2 p) {
    vec4 p4 = fract(vec4(p.xyxy) * vec4(0.1031, 0.1030, 0.0973, 0.1099));
    p4 += dot(p4, p4.wzxy + 33.33);
    return fract((p4.xxyz + p4.yzzw) * p4.zywx);
}

#ifdef VERTEX
vec4 position(mat4 transform_projection, vec4 vertex_position) {
    vec2 corner = VertexPosition.xy;
    float index = VertexTexCoord.x;
    vec4 h = hash42(vec2(index * 12.9898 + 78.233, index * 39.3467 + 11.135));
    vec4 h2 = hash42(vec2(index * 71.13 + 3.7, index * 19.7 + 5.3));
    float delay = h.w * 4.0;
    float life = 12.0 + 8.0 * h.y;
    float p = (time - delay) / life;
    float head_angle = h.x * TAU + 0.35;
    float head_radius = 0.0;
    float tail_radius = 0.0;
    float w = 0.0;
    float bright = 0.0;
    if (p > 0.0 && p < 1.0) {
        float e = 1.0 - (1.0 - p) * (1.0 - p);
        float r_birth = radius * (0.25 + 0.50 * h2.x);
        float reach = r_birth + radius * (0.65 + 1.10 * h.z) * e;
        float p_tail = max(p - 0.120 * size_scale * trail_scale, 0.0);
        float e_tail = 1.0 - (1.0 - p_tail) * (1.0 - p_tail);
        float reach_tail = r_birth + radius * (0.65 + 1.10 * h.z) * e_tail;
        head_radius = reach;
        tail_radius = reach_tail;
        w = radius * (0.012 + 0.016 * h2.y) * (1.0 - 0.20 * p) * size_scale;
        float fade = smoothstep(0.0, 0.14, p) * pow(1.0 - p, 1.30);
        bright = fade * 1.10;
    }
    if (bright <= 0.001) {
        // 退化成一个点, 不产生任何片元
        v_local = vec2(0.0, 0.0);
        v_params = vec3(0.0);
        return transform_projection * vec4(center, 0.0, 1.0);
    }
    vec2 dir = vec2(cos(head_angle), sin(head_angle));
    vec2 head = center + dir * head_radius;
    vec2 tail = center + dir * tail_radius;
    vec2 delta = head - tail;
    float len = length(delta);
    vec2 ndir = (len > 0.0001) ? delta / len : vec2(1.0, 0.0);
    vec2 nrm = vec2(-ndir.y, ndir.x);
    float pad = w * 3.2;
    float total_len = len + pad * 2.0;
    float along = corner.x * total_len - pad;
    float across = corner.y * (pad * 2.0) - pad;
    vec2 pos = tail + ndir * along + nrm * across;
    v_local = vec2(along, across);
    v_params = vec3(w, len, bright);
    return transform_projection * vec4(pos, 0.0, 1.0);
}

#else
vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords) {
    float w = v_params.x;
    float len = v_params.y;
    float bright = v_params.z;
    if (bright <= 0.0) {
        return vec4(0.0, 0.0, 0.0, 0.0);
    }
    // 到「头 -> 尾」线段的距离(两端是圆头)
    float d;
    if (v_local.x < 0.0) {
        d = length(v_local);
    } else if (v_local.x > len) {
        d = length(vec2(v_local.x - len, v_local.y));
    } else {
        d = abs(v_local.y);
    }
    float core = smoothstep(w, 0.0, d) * 1.6;
    float glow = smoothstep(w * 3.0, 0.0, d) * 0.30;
    float along = clamp(1.0 - v_local.x / max(len, 0.0001), 0.0, 1.0);
    float taper = 1.0 - 0.80 * along;
    return vec4(vec3((core + glow) * taper * bright * opacity), 1.0);
}
#endif
