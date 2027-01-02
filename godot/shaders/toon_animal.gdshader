shader_type spatial;
render_mode diffuse_toon, specular_toon;

uniform vec4 albedo_color : source_color = vec4(0.6, 0.4, 0.2, 1.0);
uniform vec4 rim_color : source_color = vec4(1.0, 0.94, 0.78, 1.0);
uniform vec4 shadow_tint : source_color = vec4(0.42, 0.36, 0.48, 1.0);
uniform float rim_strength : hint_range(0.0, 1.5) = 0.62;
uniform float rim_power : hint_range(1.0, 6.0) = 2.6;
uniform float roughness_val : hint_range(0.05, 1.0) = 0.55;
uniform vec4 emission_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float emission_strength : hint_range(0.0, 4.0) = 0.0;

void fragment() {
	float wrap = clamp(dot(normalize(NORMAL), normalize(VIEW)) * 0.15 + 0.85, 0.0, 1.0);
	ALBEDO = mix(albedo_color.rgb * shadow_tint.rgb, albedo_color.rgb, wrap);
	ROUGHNESS = roughness_val;
	SPECULAR = 0.38;
	float ndotv = clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0);
	float fresnel = pow(1.0 - ndotv, rim_power);
	EMISSION = emission_color.rgb * emission_strength + rim_color.rgb * fresnel * rim_strength;
}
