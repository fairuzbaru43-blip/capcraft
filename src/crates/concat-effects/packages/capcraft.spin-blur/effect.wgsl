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
    let span = params.amount * 0.0025 * (0.75 + 0.25 * sin(frame.time * params.speed * 0.08));
    var c = vec4<f32>(0.0);
    for (var n: i32 = 0; n < 12; n++) {
        c += tap(turn(d, (f32(n) / 11.0 - 0.5) * span) / aspect() + 0.5);
    }
    return c / 12.0;
}
