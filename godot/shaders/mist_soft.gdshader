shader_type spatial;
render_mode unshaded, cull_disabled, shadows_disabled, depth_draw_never;

uniform vec4 mist_color : source_color = vec4(0.92, 0.96, 0.99, 0.16);

void fragment() {
	float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 1.4);
	float pulse = 0.75 + 0.25 * sin(TIME * 1.4 + VERTEX.y * 2.0);
	ALBEDO = mist_color.rgb;
	ALPHA = mist_color.a * pulse * (0.35 + fres * 0.65);
}
