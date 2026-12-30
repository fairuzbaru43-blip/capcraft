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
    let span = 1.2 - params.speed * 0.008;
    let t = 1.0 - clamp(frame.clip_time / span, 0.0, 1.0);
    let e = t * t * params.amount * 0.01;
    let p = turn((uv - 0.5) * aspect(), e * 3.14159) / (1.0 + e * 1.4) / aspect() + 0.5;
    return tap(p);
}
