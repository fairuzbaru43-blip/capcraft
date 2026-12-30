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
    if (frame.clip_length <= 0.0) {
        return c;
    }
    let span = min(0.9 - params.speed * 0.006, frame.clip_length);
    let t = clamp((frame.clip_time - (frame.clip_length - span)) / span, 0.0, 1.0) * params.amount * 0.01;
    if (t <= 0.0) {
        return c;
    }
    let h = max(1.0 - t * 1.7, 0.004);
    let w = max(1.0 - max(t - 0.55, 0.0) * 2.4, 0.0);
    let p = (uv - 0.5) / vec2<f32>(max(w, 0.001), h) + 0.5;
    let inside = step(abs(p.x - 0.5), 0.5) * step(abs(p.y - 0.5), 0.5);
    let q = tap(p);
    let white = smoothstep(0.3, 0.6, t);
    return vec4<f32>(mix(q.rgb, vec3<f32>(1.0), white) * inside * (1.0 - smoothstep(0.85, 1.0, t)), c.a);
}
