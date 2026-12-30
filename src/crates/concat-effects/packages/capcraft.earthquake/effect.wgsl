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
    let t = frame.time * (4.0 + params.speed * 0.16);
    let d = vec2<f32>(sin(t * 7.1) * sin(t * 2.3), cos(t * 8.7) * sin(t * 3.1 + 1.0)) * 0.045 * k;
    let p = turn((uv - 0.5) * aspect(), sin(t * 5.3) * 0.035 * k) / aspect() / (1.0 + 0.14 * k) + 0.5 + d;
    var c = vec4<f32>(0.0);
    for (var n: i32 = 0; n < 3; n++) {
        c += tap(p + d * (f32(n) / 3.0 - 0.4) * 0.5);
    }
    return c / 3.0;
}
