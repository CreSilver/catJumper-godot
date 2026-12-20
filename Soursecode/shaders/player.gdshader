shader_type canvas_item;
render_mode unshaded;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform vec3 tint_color : source_color = vec3(1.0, 0.0, 0.0);
uniform float intensity : hint_range(0.0, 1.0) = 1.0;

void fragment() {
	vec4 front = textureLod(screen_texture, SCREEN_UV, 0.0);
	
	// Ošetření premultiplied alpha pro CanvasGroup
	if (front.a > 0.0001) {
		front.rgb /= front.a;
	}
	
	vec3 mixed_rgb = mix(front.rgb, tint_color, intensity);
	COLOR = vec4(mixed_rgb, front.a) * COLOR;
}