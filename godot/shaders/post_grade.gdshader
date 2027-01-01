shader_type canvas_item;

uniform float vignette_strength : hint_range(0.0, 0.8) = 0.28;
uniform vec4 tint_color : source_color = vec4(0.04, 0.08, 0.16, 1.0);

void fragment() {
	vec2 uv = UV - vec2(0.5);
	float dist = length(uv * vec2(1.0, 0.85));
	float vig = smoothstep(0.38, 0.88, dist) * vignette_strength;
	COLOR = vec4(tint_color.rgb, vig);
}
