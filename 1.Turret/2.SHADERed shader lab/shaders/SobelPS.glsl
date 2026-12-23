#version 330

uniform sampler2D uTex; // Vinculado al Render Texture en el nuevo pass
uniform vec2 uResolution;
out vec4 outColor;

float lum(vec2 uv) {
    vec3 c = texture(uTex, uv).rgb;
    return dot(c, vec3(0.299, 0.587, 0.114));
}

void main() {
    vec2 uv = gl_FragCoord.xy / uResolution;
    vec2 px = 1.0 / uResolution;

    // Vecindad 3x3:
    // tl  tm  tr
    // ml  mm  mr
    // bl  bm  br
    float tl = lum(uv + vec2(-px.x,  px.y));
    float tm = lum(uv + vec2( 0.0,  px.y));
    float tr = lum(uv + vec2( px.x,  px.y));

    float ml = lum(uv + vec2(-px.x,  0.0));
    float mr = lum(uv + vec2( px.x,  0.0));

    float bl = lum(uv + vec2(-px.x, -px.y));
    float bm = lum(uv + vec2( 0.0, -px.y));
    float br = lum(uv + vec2( px.x, -px.y));

    float gx = (tr + 2.0 * mr + br) - (tl + 2.0 * ml + bl);
    float gy = (tl + 2.0 * tm + tr) - (bl + 2.0 * bm + br);

    float edge = length(vec2(gx, gy)); // equivale a sqrt(gx*gx + gy*gy)
    float mask = smoothstep(0.15, 0.45, edge);

    outColor = vec4(vec3(mask), 1.0);
}