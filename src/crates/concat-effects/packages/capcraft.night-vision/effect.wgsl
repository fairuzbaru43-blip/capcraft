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
    let n = hash(floor(uv * frame.size * 0.5), floor(frame.time * (6.0 + params.speed * 0.2)));
    let v = pow(clamp(luma(c.rgb), 0.0, 1.0), 0.7) + (n - 0.5) * 0.18;
    var g = vec3<f32>(0.08, 1.0, 0.2) * v;
    g = vignette(g, uv, 0.9);
    g += max(c.rgb - vec3<f32>(1.0), vec3<f32>(0.0));
    return vec4<f32>(mix(c.rgb, g, params.amount * 0.01), c.a);
}
