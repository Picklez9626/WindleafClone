shader_type canvas_item;

uniform vec2 player_pos = vec2(0.0);  // Player world position (set by script)
uniform float cutout_radius = 120.0;  // Radius of the transparent circle (in pixels)
uniform float edge_softness = 30.0;   // Soft edge fade (in pixels)
uniform bool player_behind = false;   // Only cut when player is behind

varying vec2 world_pos;

void vertex() {
	// Compute world position in vertex shader where MODEL_MATRIX is correct
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);

	if (player_behind) {
		float dist = distance(world_pos, player_pos);
		float alpha_factor = smoothstep(cutout_radius - edge_softness, cutout_radius, dist);
		tex_color.a *= alpha_factor;
	}

	COLOR = tex_color;
}
