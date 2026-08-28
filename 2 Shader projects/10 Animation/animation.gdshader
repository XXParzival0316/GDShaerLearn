shader_type canvas_item;

uniform int frames = 4;
uniform int current_frame = 0;
uniform float speed = 6.;

void vertex() {
    VERTEX.x /= float(frames);
}

void fragment() {
    float frames_width = 1.0/ float(frames);
    // float capped_frame = mod(float(int(TIME * speed)), float(frames)); // looped animation
    float capped_frame = mod(float(float(current_frame)), float(frames));
    float uv_x = (UV.x * frames_width) + frames_width * float(capped_frame);
    COLOR = texture(TEXTURE, vec2(uv_x, UV.y));
}
