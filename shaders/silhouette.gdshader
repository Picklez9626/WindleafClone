shader_type canvas_item;

uniform vec4 silhouette_color : source_color = vec4(1.0, 1.0, 1.0, 0.6);

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	if (tex.a > 0.1) {
		COLOR = silhouette_color;
	} else {
		COLOR = vec4(0.0);
	}
}
