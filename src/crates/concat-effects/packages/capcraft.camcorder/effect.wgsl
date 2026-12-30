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
    var rgb = contrast(saturation(c.rgb, 1.0 - 0.25 * k), 1.0 - 0.08 * k);
    rgb *= 1.0 - 0.12 * k * step(0.5, fract(uv.y * frame.size.y / 4.0));
    let ar = aspect();
    let q = abs(uv - 0.5) * ar;
    let lim = vec2<f32>(0.5) * ar - vec2<f32>(0.04);
    let thick = 0.005;
    let h = step(abs(q.y - lim.y), thick) * step(lim.x - 0.08, q.x) * step(q.x, lim.x + thick);
    let v = step(abs(q.x - lim.x), thick) * step(lim.y - 0.08, q.y) * step(q.y, lim.y + thick);
    rgb = mix(rgb, vec3<f32>(1.0), max(h, v) * step(0.001, k));
    let dot_at = length((uv - vec2<f32>(0.0, 0.0)) * ar - vec2<f32>(0.09, 0.09));
    let blink = step(fract(frame.time * (0.4 + params.speed * 0.012)), 0.6);
    let rec = smoothstep(0.018, 0.015, dot_at) * blink * step(0.001, k);
    rgb = mix(rgb, vec3<f32>(1.0, 0.08, 0.08), rec);
    return vec4<f32>(rgb, max(c.a, max(rec, max(h, v)) * step(0.001, k)));
}
