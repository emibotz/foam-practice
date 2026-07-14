shader_type spatial;
render_mode unshaded;
render_mode cull_disabled;

uniform vec4 front_color: source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform vec4 back_color: source_color = vec4(0.0, 0.0, 0.0, 1.0);

void vertex() {
}

void fragment() {
	if (FRONT_FACING) {
		ALBEDO = front_color.rgb;
		ALPHA = front_color.a;
	} else {
		ALBEDO = back_color.rgb;
		ALPHA = back_color.a;
	}
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
