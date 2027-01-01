shader_type spatial;

uniform vec4 albedo_color : source_color = vec4(0.24, 0.28, 0.34, 1.0);
uniform vec4 sky_reflect_color : source_color = vec4(0.45, 0.76, 0.98, 1.0);
uniform vec4 sun_reflect_color : source_color = vec4(1.0, 0.94, 0.75, 1.0);
uniform float wetness : hint_range(0.0, 1.0) = 0.72;
uniform float scroll_speed : hint_range(0.0, 20.0) = 6.0;

varying vec3 v_world_pos;

float hash21(vec2 p) {
	p = fract(p * vec2(123.34, 456.21));
	p += dot(p, p + 45.32);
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
	v_world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	// Procedural wet puddle mask on road surface
	vec2 uv_w = vec2(v_world_pos.x * 0.42, (v_world_pos.z - TIME * scroll_speed * 0.15) * 0.25);
	float n1 = vnoise(uv_w);
	float n2 = vnoise(uv_w * 2.3 + vec2(3.1, 1.7));
	float puddle = smoothstep(0.32, 0.72, n1 * 0.65 + n2 * 0.35) * wetness;

	vec3 n = normalize(NORMAL);
	vec3 v = normalize(VIEW);
	float ndotv = clamp(dot(n, v), 0.0, 1.0);
	float fresnel = pow(1.0 - ndotv, 3.2);

	// Convincing fake ray-traced sky & sun sheen reflection on wet road
	float center_glint = exp(-abs(v_world_pos.x) * 0.22) * fresnel * puddle;
	vec3 refl = mix(sky_reflect_color.rgb, sun_reflect_color.rgb, clamp(center_glint * 1.2, 0.0, 1.0));

	ALBEDO = mix(albedo_color.rgb, albedo_color.rgb * 0.68, puddle * 0.45);
	ROUGHNESS = mix(0.65, 0.08, puddle);
	METALLIC = puddle * 0.22;
	SPECULAR = mix(0.35, 0.95, puddle);
	EMISSION = refl * (fresnel * puddle * 0.58) + sun_reflect_color.rgb * (center_glint * 0.38);
}
