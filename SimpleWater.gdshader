// Define the shader type as a canvas item shader
shader_type canvas_item;

// Declare uniform variables to be passed from the script
uniform sampler2D noise : repeat_enable; // First noise texture for depth effects, set to repeat
uniform sampler2D noise2 : repeat_enable; // Second noise texture for additional depth effects
uniform vec2 scroll = vec2(0.05, 0.05); // Scrolling speed for the first noise texture
uniform vec2 scroll2 = vec2(-0.05, -0.05); // Scrolling speed for the second noise texture
uniform float distortion_strength : hint_range(-1, 1) = 0.0; // Strength of distortion applied to screen texture
uniform sampler2D screen_texture : hint_screen_texture; // Texture of the screen to be distorted
uniform vec4 tone_color : source_color; // Base color tone to be applied to the water effect
//uniform vec4 top_color : source_color; // Color applied to the top layer of the water effect
uniform float light_start : hint_range(0.0, 1.0) = 0.275; // Start of the light range for the smoothstep function
uniform float light_end : hint_range(0.0, 1.0) = 0.4; // End of the light range for the smoothstep function

// Main fragment shader function
void fragment() {
    // Sample the first noise texture at the UV coordinates with scrolling effect over time
    vec4 noise_col = texture(noise, UV + scroll * TIME);

    // Calculate depth by multiplying the red channels of both noise textures for depth information
    float depth = texture(noise, UV + scroll * TIME).r * texture(noise2, UV + scroll2 * TIME).r;

    // Sample the screen texture at the distorted UV coordinates influenced by the depth value
    vec4 screen_col = texture(screen_texture, SCREEN_UV + distortion_strength * vec2(depth)); // Apply distortion based on depth

    // Calculate the top light color using a smooth transition based on depth
    //vec4 top_light = smoothstep(light_start, light_end, depth);// * top_color;

    // Combine the screen color, tone color, and top light to produce the final color output
    COLOR = screen_col * tone_color;// * top_light; // Final color is a blend of screen texture, tone color, and light effect
}
