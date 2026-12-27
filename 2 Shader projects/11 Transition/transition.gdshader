shader_type canvas_item;

uniform float size: hint_range(0.0, 1.0);
//uniform float ratio;

void fragment() {
	//float ratio = 1920. / 1080.;
	// 偏导函数
	float ratio = dFdy(UV.y) / dFdx(UV.x);
	vec2 ratio_uv = vec2(mix(0.5, UV.x, ratio), UV.y);
	float circle = distance(vec2(0.5), ratio_uv);
	COLOR.a = step(size * 1.2, circle);
}
