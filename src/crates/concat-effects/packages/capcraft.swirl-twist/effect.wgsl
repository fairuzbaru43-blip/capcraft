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
    let d = (uv - 0.5) * aspect();
    let fall = max(1.0 - length(d) * 1.8, 0.0);
    let a = fall * fall * params.amount * 0.04 * sin(frame.time * (0.3 + params.speed * 0.03));
    return tap(turn(d, a) / aspect() + 0.5);
}
