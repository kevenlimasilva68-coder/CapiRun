shader_type spatial;

uniform vec4 base_gold : source_color = vec4(1.0, 0.82, 0.14, 1.0);
uniform vec4 shimmer_col : source_color = vec4(1.0, 0.98, 0.80, 1.0);

void fragment() {
	vec3 n = normalize(NORMAL);
	vec3 v = normalize(VIEW);
	float ndotv = clamp(dot(n, v), 0.0, 1.0);
	float fresnel = pow(1.0 - ndotv, 2.5);
	// Sweeping shimmer band across coin face
	float sweep = sin(TIME * 4.5 + VERTEX.y * 5.0 + VERTEX.x * 3.0);
	float band = smoothstep(0.72, 0.98, sweep);
	ALBEDO = mix(base_gold.rgb, shimmer_col.rgb, band * 0.45);
	METALLIC = 0.45;
	ROUGHNESS = 0.22;
	SPECULAR = 0.85;
	EMISSION = base_gold.rgb * (0.28 + 0.12 * sin(TIME * 3.0)) + shimmer_col.rgb * (fresnel * 0.55 + band * 0.65);
}
