shader_type spatial;
render_mode cull_back, specular_schlick_ggx;

uniform vec3 shallow_color : source_color = vec3(0.04, 0.72, 0.76);
uniform vec3 mid_color : source_color = vec3(0.02, 0.38, 0.64);
uniform vec3 deep_color : source_color = vec3(0.01, 0.13, 0.34);
uniform vec3 sky_zenith : source_color = vec3(0.14, 0.52, 0.92);
uniform vec3 sky_horizon : source_color = vec3(0.66, 0.90, 1.0);
uniform vec3 sun_color : source_color = vec3(1.0, 0.95, 0.80);
uniform vec3 sun_dir = vec3(-0.38, 0.42, -0.82);
uniform float wave_amp = 0.26;
uniform float shore_edge_x = 4.1;

varying vec3 v_world_pos;
varying float v_wave_h;

// Gerstner-style layered wave displacement
vec3 gerstner_wave(vec2 pos, float t, vec2 dir, float freq, float amp, float spd, inout vec3 tangent, inout vec3 binormal) {
	vec2 d = normalize(dir);
	float ph = dot(d, pos) * freq + t * spd;
	float s = sin(ph);
	float c = cos(ph);
	float steep = 0.45;
	vec3 disp = vec3(d.x * steep * amp * c, amp * s, d.y * steep * amp * c);
	tangent += vec3(-d.x * d.x * steep * amp * freq * s, d.x * amp * freq * c, -d.x * d.y * steep * amp * freq * s);
	binormal += vec3(-d.x * d.y * steep * amp * freq * s, d.y * amp * freq * c, -d.y * d.y * steep * amp * freq * s);
	return disp;
}

void vertex() {
	vec3 wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	// Subtle shore damping right against the pier pilings
	float shore_t = clamp((abs(wpos.x) - 3.6) / 6.0, 0.25, 1.0);
	float amp = wave_amp * shore_t;

	vec3 tangent = vec3(1.0, 0.0, 0.0);
	vec3 binormal = vec3(0.0, 0.0, 1.0);
	vec3 disp = vec3(0.0);

	disp += gerstner_wave(wpos.xz, TIME, vec2(0.85, 0.52), 0.28, amp * 0.55, 2.1, tangent, binormal);
	disp += gerstner_wave(wpos.xz, TIME, vec2(-0.62, 0.78), 0.42, amp * 0.35, 2.6, tangent, binormal);
	disp += gerstner_wave(wpos.xz, TIME, vec2(0.25, -0.96), 0.68, amp * 0.22, 3.3, tangent, binormal);
	disp += gerstner_wave(wpos.xz, TIME, vec2(-0.92, -0.38), 1.05, amp * 0.12, 3.9, tangent, binormal);

	VERTEX += disp;
	NORMAL = normalize(cross(binormal, tangent));
	v_world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	v_wave_h = disp.y;
}

// Analytical scrolling micro-ripple normal perturbation (no external texture needed!)
vec3 ripple_normal(vec2 p, float t) {
	float r1 = sin(p.x * 1.9 + t * 2.4 + cos(p.y * 1.5 - t * 1.8));
	float r2 = cos(p.y * 2.6 - t * 2.9 + sin(p.x * 2.1 + t * 2.1));
	float r3 = sin((p.x + p.y) * 3.8 + t * 3.5);
	float r4 = cos((p.x - p.y) * 4.4 - t * 3.1);
	float dx = (r1 * 0.45 + r3 * 0.30 + r4 * 0.25) * 0.16;
	float dz = (r2 * 0.45 + r3 * 0.30 - r4 * 0.25) * 0.16;
	return normalize(vec3(dx, 1.0, dz));
}

void fragment() {
	// Combine Gerstner wave normal with scrolling fine micro-ripples
	vec3 r_n = ripple_normal(v_world_pos.xz * 0.85, TIME);
	vec3 n_view = normalize(NORMAL + vec3(r_n.x * 0.55, 0.0, r_n.z * 0.55));
	vec3 v_view = normalize(VIEW);

	// World-space reflection vector for convincing fake ray-traced sky & sun reflection
	vec3 n_world = normalize((INV_VIEW_MATRIX * vec4(n_view, 0.0)).xyz);
	vec3 v_world = normalize((INV_VIEW_MATRIX * vec4(v_view, 0.0)).xyz);
	vec3 refl_dir = reflect(-v_world, n_world);
	vec3 s_dir = normalize(sun_dir);

	// Procedural reflected sky dome + soft horizon clouds + sun disk
	float sky_t = clamp(refl_dir.y * 1.35 + 0.12, 0.0, 1.0);
	vec3 sky_refl = mix(sky_horizon, sky_zenith, pow(sky_t, 0.65));
	float cloud_wisp = smoothstep(0.45, 0.85, sin(refl_dir.x * 5.0 + TIME * 0.15) * cos(refl_dir.z * 4.0));
	sky_refl = mix(sky_refl, vec3(0.96, 0.98, 1.0), cloud_wisp * 0.18 * (1.0 - sky_t));

	// Sun halo & crisp specular glints dancing across wave facets
	float sun_align = max(dot(refl_dir, s_dir), 0.0);
	float sun_halo = pow(sun_align, 22.0) * 0.55;
	float sun_glint = pow(sun_align, 190.0) * 2.6;
	vec3 full_refl = sky_refl + sun_color * (sun_halo + sun_glint);

	// Depth & shore distance color gradient (turquoise near pier -> sapphire deep sea)
	float dist_from_pier = max(abs(v_world_pos.x) - shore_edge_x, 0.0);
	float depth_t = clamp(dist_from_pier / 28.0, 0.0, 1.0);
	vec3 water_col = mix(shallow_color, mid_color, smoothstep(0.0, 0.38, depth_t));
	water_col = mix(water_col, deep_color, smoothstep(0.32, 1.0, depth_t));

	// Subsurface scattering turquoise glow through backlit wave crests
	float sss = clamp(v_wave_h * 2.6, 0.0, 1.0) * pow(max(dot(v_world_pos * 0.0 + s_dir, -v_world), 0.0) * 0.5 + 0.5, 2.0);
	water_col += vec3(0.04, 0.36, 0.34) * sss * 0.65;

	// Schlick Fresnel blending water body with fake ray-traced sky reflection
	float ndotv = clamp(dot(n_view, v_view), 0.0, 1.0);
	float fresnel = 0.05 + 0.95 * pow(1.0 - ndotv, 3.8);
	vec3 final_col = mix(water_col, full_refl, clamp(fresnel * 0.85, 0.0, 0.92));

	// Animated shore foam surging against pier/breakwater rocks + wave crest whitecaps
	float shore_surge = sin(v_world_pos.z * 0.55 - TIME * 2.8) * 0.55 + cos(v_world_pos.z * 1.15 + TIME * 1.9) * 0.30;
	float shore_foam = smoothstep(2.6 + shore_surge, 0.3, dist_from_pier);
	float foam_lace = smoothstep(0.15, 0.85, sin(v_world_pos.z * 2.4 + v_world_pos.x * 2.1 - TIME * 3.0) * 0.5 + 0.5);
	shore_foam *= (0.55 + 0.45 * foam_lace);

	float crest_foam = smoothstep(0.18, 0.34, v_wave_h) * smoothstep(0.25, 0.85, r_n.x * 3.0 + 0.5);
	float total_foam = clamp(shore_foam * 0.92 + crest_foam * 0.65, 0.0, 1.0);
	final_col = mix(final_col, vec3(0.95, 0.98, 1.0), total_foam);

	ALBEDO = final_col * 0.55;
	ROUGHNESS = mix(0.06, 0.55, total_foam);
	SPECULAR = 0.95;
	EMISSION = final_col * 0.52 + sun_color * sun_glint * 0.55;
}
