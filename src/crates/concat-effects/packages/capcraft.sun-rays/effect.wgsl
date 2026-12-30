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
    let d = (uv - vec2<f32>(0.5, -0.2)) * aspect();
    let a = atan2(d.x, d.y);
    let t = frame.time * (0.1 + params.speed * 0.012);
    let ray = max(sin(a * 17.0 + t) * sin(a * 9.0 - t * 1.7), 0.0);
    let glow = vec3<f32>(1.0, 0.85, 0.55) * ray * exp(-length(d) * 1.1) * params.amount * 0.012;
    return vec4<f32>(screen(c.rgb, clamp(glow, vec3<f32>(0.0), vec3<f32>(1.0))), c.a);
}
