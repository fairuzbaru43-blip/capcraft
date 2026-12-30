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
    let t = floor(frame.time * (6.0 + params.speed * 0.18));
    let j = (vec2<f32>(hash(vec2<f32>(t, 1.0), 2.0), hash(vec2<f32>(t, 2.0), 3.0)) - 0.5) * 0.05 * k;
    let p = (uv - 0.5) / (1.0 + 0.06 * k) + 0.5 + j;
    let g = tap(p);
    let r = tap(p + j * 0.7 + vec2<f32>(0.008 * k, 0.0)).r;
    let b = tap(p - j * 0.7 - vec2<f32>(0.008 * k, 0.0)).b;
    return vec4<f32>(r, g.g, b, g.a);
}
