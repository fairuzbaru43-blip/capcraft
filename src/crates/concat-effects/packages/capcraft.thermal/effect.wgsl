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
    let v = clamp(luma(c.rgb) + 0.04 * sin(frame.time * params.speed * 0.05), 0.0, 1.0);
    var h = mix(vec3<f32>(0.05, 0.0, 0.3), vec3<f32>(0.6, 0.0, 0.65), smoothstep(0.0, 0.33, v));
    h = mix(h, vec3<f32>(1.0, 0.25, 0.0), smoothstep(0.33, 0.66, v));
    h = mix(h, vec3<f32>(1.0, 1.0, 0.4), smoothstep(0.66, 1.0, v));
    let hot = h + max(c.rgb - vec3<f32>(1.0), vec3<f32>(0.0));
    return vec4<f32>(mix(c.rgb, hot, params.amount * 0.01), c.a);
}
