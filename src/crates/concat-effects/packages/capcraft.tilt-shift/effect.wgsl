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
    let soft = smoothstep(0.1, 0.38, abs(uv.y - 0.5)) * params.amount * 0.2 * (frame.size.y / 720.0);
    var c = vec4<f32>(0.0);
    for (var n: i32 = 0; n < 20; n++) {
        let a = f32(n) * 2.39996;
        let r = sqrt((f32(n) + 0.5) / 20.0) * soft;
        c += tap(uv + vec2<f32>(cos(a), sin(a)) * r * texel());
    }
    c /= 32.0;
    return vec4<f32>(saturation(c.rgb, 1.0 + params.amount * 0.002), c.a);
}
