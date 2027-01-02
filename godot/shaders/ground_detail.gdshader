shader_type spatial;
render_mode diffuse_toon, specular_schlick_ggx;

uniform vec4 albedo_color : source_color = vec4(0.55, 0.42, 0.28, 1.0);
uniform vec4 tint_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float noise_scale : hint_range(0.2, 8.0) = 2.4;
uniform float noise_strength : hint_range(0.0, 0.45) = 0.16;
uniform float roughness_val : hint_range(0.2, 1.0) = 0.82;

varying vec3 v_world;

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 345.45));
	p += dot(p, p + 34.345);
	return fract(p.x * p.y);
}

float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	float a = hash21(i);
	float b = hash21(i + vec2(1.0, 0.0));
	float c = hash21(i + vec2(0.0, 1.0));
	float d = hash21(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

void vertex() {
	v_world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec2 p = v_world.xz * noise_scale;
	float n = vnoise(p) * 0.62 + vnoise(p * 2.7 + 4.2) * 0.38;
	float grain = (n - 0.5) * noise_strength;
	vec3 base = albedo_color.rgb * tint_color.rgb;
	ALBEDO = clamp(base * (1.0 + grain) + vec3(grain * 0.08), 0.0, 1.0);
	ROUGHNESS = roughness_val;
	SPECULAR = 0.22;
}
