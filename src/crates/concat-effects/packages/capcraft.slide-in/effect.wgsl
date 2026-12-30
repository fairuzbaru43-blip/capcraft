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
    let span = 1.3 - params.speed * 0.008;
    let t = clamp(frame.clip_time / span, 0.0, 1.0);
    let fall = abs(cos(t * 7.85398)) * (1.0 - t) * (1.0 - t) * params.amount * 0.004;
    let p = uv + vec2<f32>(0.0, fall);
    let c = tap(p);
    return vec4<f32>(c.rgb * step(p.y, 1.0), c.a);
}
