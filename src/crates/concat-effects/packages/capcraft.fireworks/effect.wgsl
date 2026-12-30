struct Params { amount: f32, speed: f32 }

fn tap(p: vec2<f32>) -> vec4<f32> {
    return sample(clamp(p, vec2<f32>(0.0), vec2<f32>(1.0)));
}
fn turn(p: vec2<f32>, a: f32) -> vec2<f32> {
    return vec2<f32>(p.x * cos(a) - p.y * sin(a), p.x * sin(a) + p.y * cos(a));
}
fn aspect() -> vec2<f32> {
    return vec2<f32>(frame.size.x / max(frame.size.y, 1.0), 1.0);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = tap(uv);
    let ar = aspect();
    var light = vec3<f32>(0.0);
    for (var b: i32 = 0; b < 3; b++) {
        let clock = frame.time * (0.35 + params.speed * 0.008) + f32(b) * 0.333;
        let n = floor(clock);
        let t = fract(clock);
        let seed = vec2<f32>(n, f32(b));
        let mid = vec2<f32>(0.15 + 0.7 * hash(seed, 1.0), 0.12 + 0.4 * hash(seed, 2.0));
        let hue = hue_rotate(vec3<f32>(1.0, 0.3, 0.25), hash(seed, 3.0) * 360.0);
        for (var s: i32 = 0; s < 18; s++) {
            let a = f32(s) * 0.2244 + hash(seed, 4.0);
            let reach = (0.18 + 0.1 * hash(vec2<f32>(f32(s), n), 5.0)) * (1.0 - pow(1.0 - t, 3.0));
            let p = mid * ar + vec2<f32>(cos(a), sin(a)) * reach + vec2<f32>(0.0, t * t * 0.09);
            light += max(hue, vec3<f32>(0.0)) * (0.0016 / (distance(uv * ar, p) + 0.001)) * (1.0 - t) * 0.42;
        }
    }
    let glow = clamp(light * params.amount * 0.02, vec3<f32>(0.0), vec3<f32>(1.0));
    return vec4<f32>(screen(c.rgb, glow), c.a);
}
