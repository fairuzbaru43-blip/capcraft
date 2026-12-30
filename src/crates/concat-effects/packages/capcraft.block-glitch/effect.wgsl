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
    let k = params.amount * 0.01;
    let t = floor(frame.time * (4.0 + params.speed * 0.16));
    let cell = floor(uv * vec2<f32>(8.0, 14.0));
    let hit = step(1.0 - 0.3 * k, hash(cell, t + 1.0)) * step(0.35, hash(vec2<f32>(t, 0.0), 4.0));
    let off = (vec2<f32>(hash(cell, t + 2.0), hash(cell, t + 3.0)) - 0.5) * vec2<f32>(0.25, 0.04) * hit;
    let p = uv + off;
    let g = tap(p);
    let r = tap(p + vec2<f32>(0.02 * hit, 0.0)).r;
    let b = tap(p - vec2<f32>(0.02 * hit, 0.0)).b;
    return vec4<f32>(r, g.g, b, g.a);
}
