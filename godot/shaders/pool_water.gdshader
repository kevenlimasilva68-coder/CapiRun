shader_type spatial;
render_mode cull_disabled, specular_schlick_ggx;

uniform vec4 shallow_color : source_color = vec4(0.10, 0.78, 0.76, 0.88);
uniform vec4 deep_color : source_color = vec4(0.03, 0.38, 0.48, 0.95);

void vertex() {
	VERTEX.y += sin(TIME * 1.6 + VERTEX.x * 2.4 + VERTEX.z * 1.8) * 0.025;
}

void fragment() {
	float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 2.2);
	vec3 col = mix(deep_color.rgb, shallow_color.rgb, 0.55 + fres * 0.35);
	ALBEDO = col;
	ALPHA = mix(deep_color.a, shallow_color.a, fres);
	ROUGHNESS = 0.08;
	EMISSION = shallow_color.rgb * 0.12;
}
