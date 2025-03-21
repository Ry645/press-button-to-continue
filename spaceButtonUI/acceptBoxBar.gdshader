shader_type canvas_item;
uniform float proportionFilled : hint_range(0, 1);
uniform float degreeStart : hint_range(0.0, 360.0, 1.0);

void fragment() {
	vec2 middle = vec2(0.5, 0.5);
	vec2 point = UV - middle;
	point.y *= -1.0;
	
	float ratio = point.y/point.x;
	float angle = atan(ratio);
	
	//apparently atan2 isn't in gdshader language so i have to do this terribleness
	if (angle > 0.0 && point.x < 0.0) {
		angle += PI;
	}
	if (angle < 0.0 && point.x < 0.0) {
		angle += PI;
	}
	
	// converts negative angles to their positive coterminal counterpart
	if (angle < 0.0) {
		angle += 2.0 * PI;
	}
	
	if (angle > proportionFilled * 2.0 * PI) {
		COLOR.a = 0.0;
	}
}
