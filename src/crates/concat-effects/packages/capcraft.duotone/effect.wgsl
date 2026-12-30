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
    let v = smoothstep(0.1, 0.9, luma(c.rgb));
    let flip = step(0.5, fract(frame.time * params.speed * 0.01));
    let a = mix(vec3<f32>(0.14, 0.04, 0.38), vec3<f32>(0.0, 0.22, 0.28), flip);
    let b = mix(vec3<f32>(1.0, 0.42, 0.62), vec3<f32>(1.0, 0.86, 0.25), flip);
    let hot = mix(a, b, v) + max(c.rgb - vec3<f32>(1.0), vec3<f32>(0.0));
    return vec4<f32>(mix(c.rgb, hot, params.amount * 0.01), c.a);
}
