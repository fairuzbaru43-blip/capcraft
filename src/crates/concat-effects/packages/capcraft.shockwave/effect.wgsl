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
    let r = length(d);
    let edge = fract(frame.time * (0.3 + params.speed * 0.012)) * 1.3;
    let wave = sin((r - edge) * 40.0) * smoothstep(0.12, 0.0, abs(r - edge));
    let o = normalize(d + vec2<f32>(1e-5)) * wave * 0.04 * params.amount * 0.01;
    return tap(uv - o / aspect());
}
