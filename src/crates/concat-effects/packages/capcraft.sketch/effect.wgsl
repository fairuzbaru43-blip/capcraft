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
    let d = texel() * max(min(frame.size.x, frame.size.y) / 720.0, 1.0) * 1.5;
    let gx = luma(tap(uv + vec2<f32>(d.x, 0.0)).rgb) - luma(tap(uv - vec2<f32>(d.x, 0.0)).rgb);
    let gy = luma(tap(uv + vec2<f32>(0.0, d.y)).rgb) - luma(tap(uv - vec2<f32>(0.0, d.y)).rgb);
    let ink = clamp(length(vec2<f32>(gx, gy)) * 5.0, 0.0, 1.0);
    let grain = hash(floor(uv * frame.size), floor(frame.time * params.speed * 0.1)) * 0.06;
    let paper = vec3<f32>(0.97 - grain) * (1.0 - ink);
    let hot = paper + max(c.rgb - vec3<f32>(1.0), vec3<f32>(0.0));
    return vec4<f32>(mix(c.rgb, hot, params.amount * 0.01), c.a);
}
