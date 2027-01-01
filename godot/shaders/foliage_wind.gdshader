shader_type spatial;
render_mode diffuse_toon;

uniform vec4 albedo_color : source_color = vec4(0.24, 0.68, 0.24, 1.0);
uniform float wind_strength : hint_range(0.0, 0.4) = 0.12;
uniform float wind_speed : hint_range(0.2, 5.0) = 2.2;
uniform vec4 rim_color : source_color = vec4(0.85, 1.0, 0.72, 1.0);

void vertex() {
	vec3 world_origin = (MODEL_MATRIX * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
	float h = max(VERTEX.y, 0.0);
	float phase = world_origin.x * 0.45 + world_origin.z * 0.35;
	float sway_x = sin(TIME * wind_speed + phase + VERTEX.y * 0.9) * wind_strength * h * 0.35;
	float sway_z = cos(TIME * wind_speed * 0.8 + phase + VERTEX.x * 0.7) * wind_strength * h * 0.25;
	VERTEX.x += sway_x;
	VERTEX.z += sway_z;
}

void fragment() {
	ALBEDO = albedo_color.rgb;
	ROUGHNESS = 0.78;
	float ndotv = clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0);
	float rim = pow(1.0 - ndotv, 3.2) * 0.22;
	EMISSION = rim_color.rgb * rim;
}
