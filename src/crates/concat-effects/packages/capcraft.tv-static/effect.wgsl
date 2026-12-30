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
    let t = floor(frame.time * (8.0 + params.speed * 0.2));
    let line = floor(uv.y * 240.0);
    let c = tap(uv + vec2<f32>((hash(vec2<f32>(line, t), 1.0) - 0.5) * 0.012 * k, 0.0));
    let n = hash(floor(uv * frame.size * 0.5), t);
    let bar = smoothstep(0.12, 0.0, abs(fract(uv.y - frame.time * 0.25) - 0.5));
    let rgb = mix(c.rgb, vec3<f32>(n), k * 0.45) + vec3<f32>(bar * 0.15 * k);
    return vec4<f32>(rgb, c.a);
}
