shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
uniform float vignette_strength : hint_range(0.0, 0.8) = 0.22;
uniform vec4 tint_color : source_color = vec4(0.04, 0.08, 0.16, 1.0);
uniform vec4 grade_tint : source_color = vec4(1.0, 0.98, 0.94, 1.0);
uniform float saturation : hint_range(0.6, 1.4) = 1.06;
uniform float contrast : hint_range(0.8, 1.3) = 1.05;
uniform float heat_amount : hint_range(0.0, 1.0) = 0.0;
uniform float bloom_amount : hint_range(0.0, 1.0) = 0.22;

void fragment() {
	vec2 uv = SCREEN_UV;
	if (heat_amount > 0.001) {
		float band = smoothstep(0.18, 0.62, uv.y) * (1.0 - smoothstep(0.72, 0.95, uv.y));
		uv.x += sin(uv.y * 46.0 + TIME * 2.6) * 0.0022 * heat_amount * band;
		uv.y += cos(uv.x * 38.0 + TIME * 2.1) * 0.0014 * heat_amount * band;
	}
	vec3 col = texture(screen_tex, uv).rgb;
	float luma = dot(col, vec3(0.299, 0.587, 0.114));
	col = mix(vec3(luma), col, saturation);
	col = (col - 0.5) * contrast + 0.5;
	col *= grade_tint.rgb;
	float glow = smoothstep(0.72, 1.0, luma) * bloom_amount;
	col += col * glow * 0.35;

	vec2 vc = UV - vec2(0.5);
	float dist = length(vc * vec2(1.0, 0.85));
	float vig = smoothstep(0.42, 0.92, dist) * vignette_strength;
	col = mix(col, tint_color.rgb, vig);
	COLOR = vec4(col, 1.0);
}
