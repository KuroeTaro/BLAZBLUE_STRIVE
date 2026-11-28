#pragma language glsl3
// TRM 5UA_100_heat_follow 光环(ease arua)—— 程序化版本
// 参考:asset/game_scene/characters/TRM/texture/_IMG/move_VFX/5UA_100_heat_follow_ease_arua
//       (0-177 是画面录屏,1 张 = 1 tick;178 之后是同一张重复的火焰图,和这个效果无关)
// 对照测试:H:/_love/_probe/TRM_5UA_100_heat_follow_arua(run.bat,输出参考 vs shader 的对照图和性能)
//
// 结构:以角色身上一点为圆心、圆形为基底向外扩散的分形噪波
//   · 绿色噪波环:外沿 r_out 从 ring_radius_start 扩散到 ring_radius_end,
//                内沿 r_in(中心的洞)从 hole_radius_start 长到 hole_radius_end,两者共用一条 grow 曲线(先快后慢)
//                从内沿往外 ring_rise 的距离内逐渐变实(洞的边缘最暗),外沿按 r_out 的 ring_width 比例羽化
//   · 中心黑洞:r_in 以内画 core_color,core_start 开始在 core_fade_time 内显现(盖住角色)
//   · 噪波:各向同性的 fbm(带 domain warp,像烟)+ 沿半径拉长的 fbm(洞边缘往外的丝),
//          整体按 spread_speed 随时间放大(图案往外扩散),evolve_speed 让烟自己翻滚
//          内外沿的距离被噪波扭曲(edge_distort),所以轮廓不是正圆
//   · 坍缩:collapse_start 开始,洞缩小 collapse_shrink、外沿缩小 collapse_shrink_outer,洞被噪波一块一块填上
//   · 余烟:fog_start 开始在 fog_time 内突然变暗到 fog_level(黑洞同时消失),
//          之后 fog_settle_time 内继续变暗到 fog_level_end、外沿再扩散 fog_spread,最后在 end_time 前 end_fade_time 内淡出
//   输出 vec4(颜色, alpha),用 alpha 混合画(黑洞是不透明的黑,不能用 add)
//
// 坐标约定:shader 画在 rectangle 上(Lua 只画圆的包围盒),用 screen_coords(像素,左上角为原点,y 向下)。
//   Lua 每帧送 center(圆心的屏幕像素坐标,已含透视)和 unit_px(1 个长度单位 = 多少像素,已含透视),
//   长度类参数都以 config 的 unit 世界单位为 1.0(unit = 400)。
//   时间类参数都以 tick 为单位(参考序列帧 1 张 = 1 tick)。
// 所有参数都在 left.lua / right.lua 的 config_game_scene_LP / RP["5UA_100_heat_follow_arua"] 里。

// ---------------- 每帧由 Lua 送进来 ----------------
extern float time;                // 连续时间(tick),只增不跳
extern vec2 center;               // 圆心(屏幕像素)
extern float unit_px;             // 1 个长度单位 = 多少屏幕像素
extern float opacity;             // 整体不透明度(被打断时 Lua 淡出用)
extern vec2 noise_offset;         // 每次释放随机的噪波偏移

// ---------------- 扩散曲线(外沿和洞共用) ----------------
extern float grow_time;           // 扩散用时(tick)
extern float grow_power;          // 扩散曲线:越大开头越快、结尾越慢

// ---------------- 外沿 ----------------
extern float ring_radius_start;   // 外沿起始半径
extern float ring_radius_end;     // 外沿最终半径
extern float ring_width;          // 外沿羽化宽度(占 r_out 的比例)

// ---------------- 内沿(中心的洞) ----------------
extern float hole_radius_start;   // 洞起始半径
extern float hole_radius_end;     // 洞最终半径
extern float hole_softness;       // 洞边缘羽化宽度
extern float ring_rise_start;     // 起手时从内沿往外多远变实
extern float ring_rise;           // 扩散完后从内沿往外多远变实

// ---------------- 中心黑洞 ----------------
extern float core_start;          // 黑洞开始显现(tick)
extern float core_fade_time;      // 黑洞显现用时(tick)
extern float core_opacity;        // 黑洞不透明度
extern vec3 core_color;           // 黑洞颜色

// ---------------- 坍缩 ----------------
extern float collapse_start;      // 坍缩开始(tick)
extern float collapse_time;       // 坍缩用时(tick)
extern float collapse_shrink;     // 坍缩时洞缩小的比例
extern float collapse_shrink_outer; // 坍缩时外沿缩小的比例
extern float fill_speed;          // 坍缩时噪波填洞的速度:越大填得越满
extern float fill_softness;       // 填洞噪波块的边缘宽度(>0)

// ---------------- 余烟 / 淡入淡出 ----------------
extern float fog_start;           // 变暗成余烟开始(tick)
extern float fog_time;            // 变暗用时(tick)
extern float fog_level;           // 刚变成余烟时的亮度(相对主环)
extern float fog_level_end;       // 余烟最终亮度
extern float fog_settle_time;     // 余烟从 fog_level 变到 fog_level_end 用时(tick)
extern float fog_spread;          // 余烟期间外沿再扩散的比例
extern float fade_in_time;        // 起手淡入(tick)
extern float end_time;            // 结束(tick)
extern float end_fade_time;       // 结束前淡出用时(tick)

// ---------------- 噪波 ----------------
extern float noise_scale;         // 频率(每单位几个周期):越大烟团越碎
extern float noise_octaves;       // 烟的复杂度(层数 1-8,可以是小数)
extern float noise_roughness;     // 每层衰减:越大细节越多
extern float noise_contrast;      // alpha 对比度
extern float noise_brightness;    // alpha 偏移:越大实心面积越多
extern float warp_scale;          // domain warp 频率(相对 noise_scale)
extern float warp_octaves;        // domain warp 复杂度
extern float warp_strength;       // domain warp 强度:越大越像翻滚的烟
extern float streak_density;      // 径向丝的密度
extern float streak_octaves;      // 径向丝的复杂度
extern float radial_stretch;      // 径向丝沿半径拉长的倍数
extern float streak_mix;          // 径向丝的比例(0 = 只有烟)
extern float streak_inner;        // 从多大半径开始出现径向丝(中心不出现,避免汇聚成一点)
extern float spread_speed;        // 图案随时间放大的速度(往外扩散)
extern float evolve_speed;        // 烟自己翻滚的速度
extern float edge_distort;        // 内外沿被噪波扭曲的幅度

// ---------------- 颜色 ----------------
extern vec3 tint;                 // 颜色
extern float lum_contrast;        // 亮度对比度
extern float lum_brightness;      // 亮度偏移
extern float lum_min;             // 最暗处亮度
extern float lum_max;             // 最亮处亮度
extern float lum_gamma;           // 亮度曲线:1 = 线性,>1 中间调变暗,<1 中间调变亮

// 格点哈希(整数运算,和 6SP_P_arua.glsl 同一个):浮点 fract 链会被编译器重排,
// 同一个格点在相邻格子里算出不同的值,噪波沿格线断开出现直线;整数运算没有这个问题
float hash12(vec2 p) {
    uvec2 q = uvec2(ivec2(floor(p + 0.5)));
    uint h = q.x * 1597334677u ^ q.y * 3812015801u;
    h ^= h >> 16u;
    h *= 2246822519u;
    h ^= h >> 13u;
    h *= 3266489917u;
    h ^= h >> 16u;
    return float(h >> 8u) * (1.0 / 16777216.0);
}

float value_noise(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = f * f * (3.0 - 2.0 * f);
    float a = hash12(i);
    float b = hash12(i + vec2(1.0, 0.0));
    float c = hash12(i + vec2(0.0, 1.0));
    float d = hash12(i + vec2(1.0, 1.0));
    return a + (b - a) * u.x + (c - a) * u.y + (a - b - c + d) * u.x * u.y;
}

// 循环上限用 uniform 算出来的 n(不用常量 8,避免驱动整段展开导致编译慢),对所有像素一样,没有分支发散
float fbm(vec2 p, float octaves, float gain) {
    float v = 0.0;
    float a = 0.5;
    float total = 0.0;
    mat2 m = mat2(1.6, -1.2, 1.2, 1.6);
    int n = int(ceil(clamp(octaves, 0.0, 8.0)));
    for (int i = 0; i < n; i++) {
        float w = clamp(octaves - float(i), 0.0, 1.0);
        v += a * w * value_noise(p);
        total += a * w;
        p = m * p + vec2(17.3, 9.1);
        a *= gain;
    }
    return v / max(total, 1.0e-4);
}

// 0..1 的 ease out:1 - (1 - x)^power
float ease_out(float x, float power) {
    return 1.0 - pow(1.0 - clamp(x, 0.0, 1.0), power);
}

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords) {
    vec2 p = (screen_coords - center) / unit_px;     // 以圆心为原点,单位长度
    float r = length(p);
    vec2 dir = p / max(r, 1.0e-4);

    // ---- 时间轴(对所有像素一样) ----
    float grow = ease_out(time / grow_time, grow_power);
    float collapse = smoothstep(collapse_start, collapse_start + collapse_time, time);
    float fog = smoothstep(fog_start, fog_start + fog_time, time);
    float settle = smoothstep(fog_start + fog_time, fog_start + fog_time + fog_settle_time, time);
    float r_out = mix(ring_radius_start, ring_radius_end, grow)
                * (1.0 - collapse * collapse_shrink_outer) * (1.0 + settle * fog_spread);
    float r_in = mix(hole_radius_start, hole_radius_end, grow) * (1.0 - collapse * collapse_shrink);
    float rise = mix(ring_rise_start, ring_rise, grow);
    float env = smoothstep(-2.0, fade_in_time, time)
              * (1.0 - smoothstep(end_time - end_fade_time, end_time, time)) * opacity;
    float core_a = core_opacity * smoothstep(core_start, core_start + core_fade_time, time) * (1.0 - fog) * env;

    // ---- 提前退出(不算噪波) ----
    // 外沿以外:rr >= r - edge_distort >= r_out,alpha 一定是 0
    if (r - edge_distort >= r_out) {
        return vec4(0.0);
    }
    // 还没坍缩时,洞的深处:rr <= r + edge_distort <= r_in - hole_softness,噪波环是 0,只有黑洞
    if (collapse <= 0.0 && r + edge_distort <= r_in - hole_softness) {
        return vec4(core_color, core_a) * color;
    }

    // ---- 噪波 ----
    // 整体放大 = 图案往外扩散(按比例缩放没有奇点;沿 dir 平移会在圆心汇聚成风车状)
    float expand = 1.0 / (1.0 + spread_speed * time);
    float evolve = time * evolve_speed;
    vec2 base = p * expand * noise_scale + noise_offset;
    vec2 warp_p = base * warp_scale;
    vec2 warp = vec2(
        fbm(warp_p + vec2(0.0, evolve), warp_octaves, 0.5),
        fbm(warp_p + vec2(5.2 - evolve, 1.3), warp_octaves, 0.5)
    ) - 0.5;
    warp *= warp_strength;
    float n_smoke = fbm(base + warp + vec2(0.0, -evolve), noise_octaves, noise_roughness);
    // 径向丝:dir * k,沿切向变化快、沿半径变化慢(k 随半径缓慢增加),没有角度接缝
    float k = streak_density + r * expand * noise_scale / radial_stretch;
    float n_streak = fbm(dir * k + noise_offset.yx + warp, streak_octaves, noise_roughness);
    float n = mix(n_smoke, n_streak, streak_mix * smoothstep(streak_inner, streak_inner + 0.3, r));

    // ---- 形状 ----
    float rr = r + edge_distort * (n - 0.5) * 2.0;    // 被噪波扭曲的半径
    float band = smoothstep(r_in - hole_softness, r_in + rise, rr);
    // 坍缩:噪波大的地方先把洞填上(变成余烟后不再填)
    float fill = clamp((n - (1.0 - collapse * fill_speed)) / fill_softness, 0.0, 1.0) * (1.0 - fog);
    band = max(band, fill);
    float outer = 1.0 - smoothstep(r_out * (1.0 - ring_width), r_out, rr);
    float glow_a = clamp((n - 0.5) * noise_contrast + 0.5 + noise_brightness, 0.0, 1.0) * band * outer;
    float l = pow(clamp((n - 0.5) * lum_contrast + 0.5 + lum_brightness, 0.0, 1.0), max(lum_gamma, 1.0e-3));
    vec3 glow_rgb = tint * mix(lum_min, lum_max, l);
    glow_a *= env * mix(1.0, mix(fog_level, fog_level_end, settle), fog);

    float hole_a = core_a * (1.0 - smoothstep(r_in - hole_softness, r_in + hole_softness, rr)) * (1.0 - fill);

    // 噪波 over 黑洞
    float alpha = glow_a + hole_a * (1.0 - glow_a);
    if (alpha <= 0.002) {
        return vec4(0.0);
    }
    vec3 rgb = (glow_rgb * glow_a + core_color * hole_a * (1.0 - glow_a)) / alpha;
    return vec4(rgb, alpha) * color;
}
