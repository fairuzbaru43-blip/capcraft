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
    let d = (uv - 0.5) * aspect();
    let r = length(d) / length(aspect() * 0.5);
    let a = (atan2(d.y, d.x) + 3.14159) * 30.0;
    let t = floor(frame.time * (4.0 + params.speed * 0.16));
    let cell = floor(a);
    let thin = 1.0 - abs(fract(a) - 0.5) * 2.0;
    let start = 0.55 + hash(vec2<f32>(cell, t), 1.0) * 0.4;
    let line = step(1.0 - params.amount * 0.008, hash(vec2<f32>(cell, t), 2.0)) * smoothstep(start, start + 0.3, r) * smoothstep(0.2, 0.8, thin);
    return vec4<f32>(mix(c.rgb, vec3<f32>(1.0), line), max(c.a, line));
}
