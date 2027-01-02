shader_type spatial;
render_mode cull_disabled, diffuse_toon, shadows_disabled;

uniform vec4 piece_color : source_color = vec4(1.0, 0.82, 0.18, 1.0);
uniform float glow_strength : hint_range(0.0, 2.0) = 0.45;
uniform float flutter : hint_range(0.0, 1.0) = 0.7;

void vertex() {
	float wave = sin(TIME * 7.5 + VERTEX.x * 14.0 + VERTEX.y * 9.0);
	VERTEX.z += wave * 0.035 * flutter;
	VERTEX.x += cos(TIME * 5.2 + VERTEX.y * 11.0) * 0.012 * flutter;
}

void fragment() {
	float edge = smoothstep(0.0, 0.18, UV.x) * smoothstep(1.0, 0.82, UV.x);
	edge *= smoothstep(0.0, 0.16, UV.y) * smoothstep(1.0, 0.84, UV.y);
	vec3 col = piece_color.rgb * (0.88 + edge * 0.18);
	ALBEDO = col;
	ROUGHNESS = 0.38;
	SPECULAR = 0.55;
	float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 2.2);
	EMISSION = piece_color.rgb * (glow_strength * 0.55 + fres * 0.35);
}
