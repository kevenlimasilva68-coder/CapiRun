shader_type spatial;
render_mode cull_disabled, diffuse_toon, specular_disabled, shadows_disabled;

uniform vec4 cloud_color : source_color = vec4(1.0, 0.98, 0.95, 0.92);
uniform vec4 shade_color : source_color = vec4(0.78, 0.84, 0.94, 1.0);
uniform vec4 sun_tint : source_color = vec4(1.0, 0.86, 0.62, 1.0);
uniform float night_amount : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	float up = clamp(NORMAL.y * 0.5 + 0.5, 0.0, 1.0);
	float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 1.6);
	vec3 lit = mix(shade_color.rgb, cloud_color.rgb, 0.35 + up * 0.65);
	lit = mix(lit, sun_tint.rgb, fres * 0.22 * (1.0 - night_amount));
	lit = mix(lit, vec3(0.42, 0.46, 0.68), night_amount * 0.55);
	ALBEDO = lit;
	ROUGHNESS = 1.0;
	EMISSION = lit * (0.18 + night_amount * 0.08);
	ALPHA = 0.94;
}
