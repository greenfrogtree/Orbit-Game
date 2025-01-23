shader_type canvas_item;

void fragment() {
    vec4 color = texture(TEXTURE, UV);
    
    // Check if the pixel is white (approximately to account for precision issues).
    if (color.rgb == vec3(1.0)) {
        // If the pixel is white, keep it as it is.
        COLOR = color;
    } else {
        // If the pixel is not white, make it fully transparent.
        COLOR = vec4(0.0, 0.0, 0.0, 0.0);
    }
}
