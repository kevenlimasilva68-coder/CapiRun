shader_type spatial;
render_mode cull_disabled, specular_schlick_ggx;

uniform vec4 water_color : source_color = vec4(0.42, 0.78, 0.92, 0.82);
uniform vec4 foam_color : source_color = vec4(0.92, 0.98, 1.0, 1.0);
uniform vec4 sky_color : source_color = vec4(0.70, 0.86, 0.95, 1.0);
uniform float flow_speed : hint_range(0.2, 6.0) = 2.4;

void fragment() {
	float bands = sin((UV.y * 18.0) - TIME * flow_speed) * 0.5 + 0.5;
	float streak = sin((UV.x * 22.0) + TIME * 1.3) * 0.5 + 0.5;
	float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 2.0);
	vec3 col = mix(water_color.rgb, foam_color.rgb, bands * 0.45 + streak * 0.15);
	col = mix(col, sky_color.rgb, fres * 0.28);
	ALBEDO = col;
	ALPHA = water_color.a;
	ROUGHNESS = 0.10;
	EMISSION = col * 0.16 + foam_color.rgb * bands * 0.08;
}
