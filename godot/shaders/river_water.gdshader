shader_type spatial;
render_mode cull_disabled, specular_schlick_ggx;

uniform vec4 shallow_color : source_color = vec4(0.18, 0.62, 0.72, 0.86);
uniform vec4 deep_color : source_color = vec4(0.04, 0.22, 0.38, 0.94);
uniform vec4 sky_color : source_color = vec4(0.62, 0.82, 0.95, 1.0);
uniform vec4 foam_color : source_color = vec4(0.92, 0.98, 1.0, 1.0);
uniform float flow_speed : hint_range(0.1, 4.0) = 1.1;

varying vec3 v_world;

void vertex() {
	v_world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float wave = sin(v_world.x * 1.7 + TIME * flow_speed) * 0.035;
	wave += sin(v_world.z * 2.3 - TIME * flow_speed * 1.4) * 0.025;
	VERTEX.y += wave;
}

void fragment() {
	vec2 p = v_world.xz;
	float r1 = sin(p.x * 2.4 + TIME * 1.8 + sin(p.y * 1.6));
	float r2 = cos(p.y * 3.1 - TIME * 2.2);
	vec3 n = normalize(NORMAL + vec3(r1 * 0.12, 0.0, r2 * 0.12));
	float fres = pow(1.0 - clamp(dot(n, VIEW), 0.0, 1.0), 2.4);
	float ripple = r1 * 0.5 + 0.5;
	vec3 body = mix(deep_color.rgb, shallow_color.rgb, 0.45 + ripple * 0.25);
	vec3 col = mix(body, sky_color.rgb, fres * 0.55);
	float foam = smoothstep(0.62, 0.95, sin(p.x * 1.4 + p.y * 0.8 - TIME * 1.6) * 0.5 + 0.5);
	foam *= smoothstep(0.15, 0.0, abs(v_world.x) - 5.4);
	col = mix(col, foam_color.rgb, foam * 0.35);
	ALBEDO = col;
	ALPHA = mix(deep_color.a, 0.72, fres);
	ROUGHNESS = 0.08;
	SPECULAR = 0.85;
	EMISSION = col * 0.10 + sky_color.rgb * fres * 0.12;
}
