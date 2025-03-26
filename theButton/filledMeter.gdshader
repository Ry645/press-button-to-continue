//needs to be a vertical progress bar, sprite sheet is entirely horizontal

shader_type canvas_item;

instance uniform bool horizontal;
instance uniform bool topToBottom;
instance uniform float progress : hint_range(0.0, 1.0);
instance uniform vec2 leftUpMostPoint = vec2(0, 256);
instance uniform vec2 rightDownMostPoint = vec2(511, 383);

void fragment() {
	float actualProgress = progress;
	if (!topToBottom) {
		actualProgress = 1.0 - actualProgress;
	}
	
	// translating pixel coords to UV coords
	vec2 startUV = vec2(leftUpMostPoint.x * TEXTURE_PIXEL_SIZE.x, leftUpMostPoint.y * TEXTURE_PIXEL_SIZE.y);
	vec2 endUV = vec2(rightDownMostPoint.x * TEXTURE_PIXEL_SIZE.x, rightDownMostPoint.y * TEXTURE_PIXEL_SIZE.y);
	if (!(UV.x < startUV.x || UV.x > endUV.x || UV.y < startUV.y || UV.y > endUV.y)) {
		// converting progress into progress using certain area UV instead of UV of whole atlas texture
		float result;
		
		// switch to x or y depending on horizontal
		if (horizontal) {
			actualProgress = startUV.x + actualProgress * (endUV.x - startUV.x);
			result = UV.x - actualProgress;
		} else {
			actualProgress = startUV.y + actualProgress * (endUV.y - startUV.y);
			result = UV.y - actualProgress;
		}
		
		if (topToBottom) {
			result *= -1.0;
		}
		// disappear
		if (result < 0.0) {
			COLOR.a = 0.0;
		}
	}
	
	
	//texture(currentFrame, UV); //returns a COLOR vec4
}
