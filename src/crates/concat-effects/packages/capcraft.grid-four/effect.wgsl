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
    let cells = vec2<f32>(2.0, 2.0);
    let cell = floor(uv * cells);
    let tile = tap(fract(uv * cells));
    let pick = step(0.001, params.amount);
    let t = floor(frame.time * (0.5 + params.speed * 0.04));
    let tint = vec3<f32>(hash(cell, t + 1.0), hash(cell, t + 2.0), hash(cell, t + 3.0));
    let colored = mix(tile.rgb, tile.rgb * (0.4 + tint * 1.2), params.amount * 0.01);
    return vec4<f32>(mix(c.rgb, colored, pick), mix(c.a, tile.a, pick));
}
