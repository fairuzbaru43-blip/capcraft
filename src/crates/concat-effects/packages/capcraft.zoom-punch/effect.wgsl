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
    let t = fract(frame.time * (0.5 + params.speed * 0.02));
    let hit = pow(1.0 - t, 4.0);
    let z = 1.0 + 0.35 * k * hit;
    var c = vec4<f32>(0.0);
    for (var n: i32 = 0; n < 8; n++) {
        c += tap((uv - 0.5) / (z + f32(n) * 0.012 * k * hit) + 0.5);
    }
    return c / 8.0;
}
