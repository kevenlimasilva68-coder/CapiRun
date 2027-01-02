shader_type spatial;
render_mode diffuse_toon, specular_schlick_ggx;

uniform vec4 albedo_color : source_color = vec4(0.6, 0.5, 0.4, 1.0);
uniform vec4 rim_color : source_color = vec4(1.0, 0.92, 0.75, 1.0);
uniform float rim_strength : hint_range(0.0, 1.2) = 0.28;
uniform float wind_strength : hint_range(0.0, 0.5) = 0.0;
uniform float wind_speed : hint_range(0.2, 5.0) = 1.8;
uniform float roughness_val : hint_range(0.1, 1.0) = 0.7;

varying vec3 v_world;

float hash21(vec2 p) {
	p = fract(p * vec2(127.1, 311.7));
	p += dot(p, p + 19.19);
	return fract(p.x * p.y);
}

void vertex() {
	v_world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	if (wind_strength > 0.001) {
		float h = max(VERTEX.y, 0.0);
		float phase = v_world.x * 0.35 + v_world.z * 0.28;
		VERTEX.x += sin(TIME * wind_speed + phase + VERTEX.y) * wind_strength * h * 0.22;
		VERTEX.z += cos(TIME * wind_speed * 0.85 + phase) * wind_strength * h * 0.16;
	}
}

void fragment() {
	float n = hash21(floor(v_world.xz * 3.5));
	ALBEDO = albedo_color.rgb * (0.94 + n * 0.10);
	ROUGHNESS = roughness_val;
	SPECULAR = 0.28;
	float fres = pow(1.0 - clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0), 2.6);
	EMISSION = rim_color.rgb * fres * rim_strength;
}
