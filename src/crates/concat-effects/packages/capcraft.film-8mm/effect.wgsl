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
    let t = floor(frame.time * (10.0 + params.speed * 0.14));
    let weave = vec2<f32>(hash(vec2<f32>(t, 1.0), 1.0) - 0.5, hash(vec2<f32>(t, 2.0), 2.0) - 0.5) * 0.006 * k;
    let c = tap(uv + weave);
    var rgb = mix(c.rgb, vec3<f32>(luma(c.rgb)) * vec3<f32>(1.12, 0.98, 0.76) + vec3<f32>(0.04), k * 0.75);
    rgb *= 1.0 - 0.15 * k * hash(vec2<f32>(t, 3.0), 3.0);
    let x = hash(vec2<f32>(t, 4.0), 4.0);
    rgb += vec3<f32>(smoothstep(0.002, 0.0, abs(uv.x - x)) * 0.5 * k);
    rgb = vignette(rgb, uv, 0.6 * k);
    let side = step(uv.x, 0.075) + step(0.925, uv.x);
    let hole = step(abs(min(uv.x, 1.0 - uv.x) - 0.037), 0.018) * step(abs(fract(uv.y * 9.0) - 0.5), 0.2);
    let border = mix(vec3<f32>(0.02), vec3<f32>(0.9, 0.85, 0.75), hole);
    rgb = mix(rgb, border, side * step(0.05, k));
    return vec4<f32>(rgb, c.a);
}
