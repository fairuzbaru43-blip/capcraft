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
    let t = fract(frame.time * (0.8 + params.speed * 0.05));
    let off = 1.0 - smoothstep(0.08, 0.22, t);
    return vec4<f32>(c.rgb * (1.0 - off * params.amount * 0.01), c.a);
}
