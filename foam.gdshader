shader_type spatial;

uniform vec4 water_color: source_color = vec4(0.15, 0.85, 1.0, 1.0);
uniform vec4 foam_color: source_color = vec4(1.0, 1.0, 1.0, 1.0);

uniform float foam_distance: hint_range(1, 32) = 8;

uniform sampler2D camera_texture;

void vertex() {
}

void fragment() {
	
	ivec2 texture_size = textureSize(camera_texture, 0);
	vec2 pixel_size = vec2(1.0 / float(texture_size.x), 1.0 / float(texture_size.y));
	
	float total_color = 0.0;
	float total_weight = 0.0;
	
	// Gaussian Blur thingy.
	for (float x = -foam_distance; x - foam_distance <= 0.0; x += 1.0) {
		for (float y = -foam_distance; y - foam_distance <= 0.0; y += 1.0) {
			float weight = exp(-(x * x + y * y) / 1.0);
			float color = 1.0 - texture(camera_texture, UV + vec2(x, y) * pixel_size).r;
		
			total_color += color * weight;
			total_weight += weight;
		}
	}
	
	
	float color = total_color / total_weight;
	
	if (color > 0.0) {
		ALBEDO = foam_color.rgb;
	} else {
		ALBEDO = water_color.rgb;
	}
}
