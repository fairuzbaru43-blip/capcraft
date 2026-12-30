struct Params { amount: f32 }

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
    let y = fract(uv.y * 3.0) / 3.0 + 1.0 / 3.0;
    let c = tap(vec2<f32>(uv.x, y));
    let outer = 1.0 - step(abs(uv.y - 0.5), 1.0 / 6.0);
    let k = outer * params.amount * 0.01;
    let rgb = mix(c.rgb, vec3<f32>(luma(c.rgb)) * 0.6, k);
    return vec4<f32>(rgb, c.a);
}
