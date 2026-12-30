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
    let c = tap(uv);
    let line = 0.5 + 0.5 * sin(uv.y * 600.0);
    let roll = smoothstep(0.1, 0.0, abs(fract(uv.y - frame.time * (0.05 + params.speed * 0.006)) - 0.5));
    return vec4<f32>(c.rgb * (1.0 - 0.45 * k * line) + vec3<f32>(0.1 * k * roll), c.a);
}
