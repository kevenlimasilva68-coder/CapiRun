shader_type spatial;
render_mode cull_disabled, specular_schlick_ggx;

uniform vec4 shallow_color : source_color = vec4(0.10, 0.78, 0.76, 0.88);
uniform vec4 deep_color : source_color = vec4(0.03, 0.38, 0.48, 0.95);
uniform vec4 sky_color : source_color = vec4(0.55, 0.82, 0.92, 1.0);
uniform vec4 foam_color : source_color = vec4(0.90, 0.98, 0.96, 1.0);

varying vec3 v_world;

void vertex() {
	v_world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	VERTEX.y += sin(TIME * 1.8 + VERTEX.x * 2.6 + VERTEX.z * 1.9) * 0.03;
	VERTEX.y += cos(TIME * 2.3 + VERTEX.z * 3.4) * 0.016;
}

void fragment() {
	vec2 p = v_world.xz;
	float ripple = sin(p.x * 3.2 + TIME * 2.1) * cos(p.y * 2.7 - TIME * 1.7);
	vec3 n = normalize(NORMAL + vec3(ripple * 0.10, 0.0, ripple * 0.08));
	float fres = pow(1.0 - clamp(dot(n, VIEW), 0.0, 1.0), 2.2);
	vec3 col = mix(deep_color.rgb, shallow_color.rgb, 0.52 + fres * 0.28 + ripple * 0.06);
	col = mix(col, sky_color.rgb, fres * 0.48);
	float foam = smoothstep(0.55, 0.92, sin(p.x * 2.2 + p.y * 1.7 - TIME * 1.5) * 0.5 + 0.5);
	col = mix(col, foam_color.rgb, foam * 0.22);
	ALBEDO = col;
	ALPHA = mix(deep_color.a, shallow_color.a, fres);
	ROUGHNESS = 0.06;
	SPECULAR = 0.9;
	EMISSION = shallow_color.rgb * 0.10 + sky_color.rgb * fres * 0.14;
}
