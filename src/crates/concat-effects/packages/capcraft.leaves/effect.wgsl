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
    var c = tap(uv);
    let ar = aspect().x;
    let cols = max(round(5.0 * ar), 1.0);
    for (var layer: i32 = 0; layer < 2; layer++) {
        let s = 1.0 + f32(layer) * 0.6;
        let grid_at = vec2<f32>(uv.x * cols * s, uv.y * 5.0 * s - frame.time * (0.9) * (0.3 + params.speed * 0.014));
        let cell = floor(grid_at);
        let seed = f32(layer) * 17.0;
        if (hash(cell, seed + 1.0) >= params.amount * 0.005) {
            continue;
        }
        let phase = hash(cell, seed + 2.0) * 6.2832;
        let off = vec2<f32>(sin(frame.time * 1.6 + phase) * 0.2, 0.0);
        var q = (fract(grid_at) - 0.5 - off) / 0.26;
        q = turn(q, frame.time * 1.1 + phase);
        let m = smoothstep(1.0, 0.85, abs(q.x) * 1.0 + abs(q.y) * 1.9);
        let tint = mix(vec3<f32>(0.95, 0.55, 0.08), vec3<f32>(0.75, 0.16, 0.05), hash(cell, seed + 3.0)) + max(c.rgb - vec3<f32>(1.0), vec3<f32>(0.0));
        c = vec4<f32>(mix(c.rgb, tint, m * 0.92), max(c.a, m * 0.92));
    }
    return c;
}
