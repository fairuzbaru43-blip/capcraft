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
    let t = fract(frame.time * (0.4 + params.speed * 0.014));
    let beat = exp(-pow((t - 0.08) * 16.0, 2.0)) + 0.7 * exp(-pow((t - 0.3) * 16.0, 2.0));
    return tap((uv - 0.5) / (1.0 + 0.22 * k * beat) + 0.5);
}
