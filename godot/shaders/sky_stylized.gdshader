shader_type sky;

uniform vec3 zenith_color : source_color = vec3(0.18, 0.48, 0.92);
uniform vec3 horizon_color : source_color = vec3(0.72, 0.88, 0.98);
uniform vec3 ground_color : source_color = vec3(0.42, 0.55, 0.38);
uniform vec3 sun_color : source_color = vec3(1.0, 0.92, 0.72);
uniform vec3 sunset_color : source_color = vec3(1.0, 0.55, 0.28);
uniform vec3 moon_color : source_color = vec3(0.86, 0.90, 1.0);
uniform vec3 sun_direction = vec3(-0.35, 0.62, -0.70);
uniform float sun_size : hint_range(0.002, 0.08) = 0.018;
uniform float sun_glow : hint_range(0.0, 2.5) = 1.15;
uniform float sunset_amount : hint_range(0.0, 1.0) = 0.25;
uniform float night_amount : hint_range(0.0, 1.0) = 0.0;
uniform float star_amount : hint_range(0.0, 1.0) = 0.0;
uniform float haze_amount : hint_range(0.0, 1.0) = 0.35;

float hash13(vec3 p) {
	p = fract(p * 0.3183099 + vec3(0.1, 0.2, 0.3));
	p *= 17.0;
	return fract(p.x * p.y * p.z * (p.x + p.y + p.z));
}

void sky() {
	vec3 dir = normalize(EYEDIR);
	float up = dir.y;
	float horizon = pow(1.0 - clamp(abs(up), 0.0, 1.0), 1.7);
	vec3 zenith = mix(zenith_color, vec3(0.04, 0.05, 0.16), night_amount);
	vec3 horizon_col = mix(horizon_color, sunset_color, sunset_amount * 0.78);
	horizon_col = mix(horizon_col, vec3(0.42, 0.22, 0.55), night_amount * 0.62);
	vec3 col = mix(horizon_col, zenith, smoothstep(-0.01, 0.28, up));
	col = mix(ground_color, col, smoothstep(-0.18, 0.04, up));

	vec3 sun_dir = normalize(sun_direction);
	float sun_dot = clamp(dot(dir, sun_dir), 0.0, 1.0);
	float disc = smoothstep(1.0 - sun_size, 1.0 - sun_size * 0.25, sun_dot);
	float glow = pow(sun_dot, 28.0) * sun_glow * 0.55;
	float halo = pow(sun_dot, 8.0) * 0.12 * sun_glow;
	float day = 1.0 - night_amount;
	col += sun_color * (disc * 1.8 + glow + halo) * day;
	col += sunset_color * horizon * sunset_amount * (0.35 + 0.65 * sun_dot) * day;

	vec3 moon_dir = normalize(vec3(0.28, 0.16, -0.94));
	float moon_dot = clamp(dot(dir, moon_dir), 0.0, 1.0);
	float moon_disc = smoothstep(0.992, 0.997, moon_dot);
	float moon_glow = pow(moon_dot, 28.0) * 0.55;
	col += moon_color * (moon_disc * 1.5 + moon_glow) * night_amount;

	if (star_amount > 0.001 && up > 0.01) {
		vec3 cell = floor(dir * 70.0);
		float star = hash13(cell);
		vec3 local = fract(dir * 70.0) - 0.5;
		float twinkle = 0.55 + 0.45 * sin(TIME * 2.4 + star * 40.0);
		float spark = smoothstep(0.975, 0.995, star) * twinkle * smoothstep(0.22, 0.02, length(local));
		col += vec3(0.92, 0.95, 1.0) * spark * star_amount * smoothstep(0.01, 0.12, up);
	}

	col = mix(col, horizon_col, haze_amount * horizon * 0.28);
	COLOR = col;
}
