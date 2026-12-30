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
    let ar = aspect();
    let sun = vec2<f32>(0.5 + 0.38 * sin(frame.time * (0.1 + params.speed * 0.008)), 0.22);
    let d = (uv - sun) * ar;
    var glow = vec3<f32>(1.0, 0.75, 0.4) * (0.02 / (length(d) + 0.03));
    glow += vec3<f32>(0.4, 0.6, 1.0) * exp(-abs(d.y) * 90.0) * exp(-abs(d.x) * 2.5) * 0.7;
    for (var n: i32 = 1; n <= 3; n++) {
        let at = mix(sun, vec2<f32>(1.0) - sun, f32(n) * 0.4);
        let r = length((uv - at) * ar);
        glow += vec3<f32>(0.3, 0.5, 0.35) * smoothstep(0.012, 0.0, abs(r - 0.04 * f32(n))) * 0.6;
    }
    return vec4<f32>(screen(c.rgb, clamp(glow * params.amount * 0.012, vec3<f32>(0.0), vec3<f32>(1.0))), c.a);
}
