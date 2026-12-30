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
    let t = frame.time * (0.5 + params.speed * 0.05);
    let o = vec2<f32>(sin(uv.y * 24.0 + t * 2.0) + sin(uv.y * 11.0 - t), cos(uv.x * 20.0 + t * 1.6)) * 0.008 * k;
    return tap(uv + o);
}
