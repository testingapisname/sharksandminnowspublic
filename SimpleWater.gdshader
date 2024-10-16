shader_type canvas_item;

uniform sampler2D noise : repeat_enable;
uniform sampler2D noise2 : repeat_enable;
uniform vec2 scroll_base = vec2(0.02, 0.02); // Slower base scrolling speed
uniform vec2 scroll2_base = vec2(-0.02, -0.02); // Slower base scrolling speed for the second noise texture
uniform float distortion_strength : hint_range(-1, 1) = 0.0;
uniform sampler2D screen_texture : hint_screen_texture;
uniform vec4 tone_color : source_color;
uniform vec4 top_color : source_color;
uniform float light_start : hint_range(0.0, 1.0) = 0.275;
uniform float light_end : hint_range(0.0, 1.0) = 0.4;
uniform float wave_speed : hint_range(0.0, 1.0) = 0.1; // Reduced wave speed for smoother motion
uniform float wave_amplitude : hint_range(0.0, 0.1) = 0.02; // Amplitude of the wave oscillation

void fragment() {
    // Sample two noise values with different UV scales to create variation
    float random_noise1 = texture(noise, UV * 5.0).r; // Higher frequency noise
    float random_noise2 = texture(noise2, UV * 7.0 + TIME * 0.1).r; // Slightly different frequency and movement

    // Blend the two noise values to create a more irregular wave effect
    float blended_noise = mix(random_noise1, random_noise2, 0.5); // Blend evenly for more randomness

    // Create a wave offset using the blended noise and sine wave for added randomness
    float wave_offset = sin(UV.y * 10.0 + TIME * wave_speed + blended_noise) * wave_amplitude; 

    // Add the wave effect to the base scroll values to create more natural movement
    vec2 scroll = scroll_base + vec2(wave_offset, wave_offset * 0.5); // Adjust the scroll direction with wave effect
    vec2 scroll2 = scroll2_base + vec2(-wave_offset, wave_offset * 0.5); // Opposite direction for the second noise

    // Sample the noise textures with the modified scrolling values
    float noise_value1 = texture(noise, UV + scroll * (TIME * 0.2)).r; // Slow down scrolling speed
    float noise_value2 = texture(noise2, UV + scroll2 * (TIME * 0.2)).r; // Slow down scrolling speed for second noise

    // Combine the noise values for depth calculation
    float depth = noise_value1 * noise_value2;

    // Sample the screen texture with distortion based on depth
    vec4 screen_col = texture(screen_texture, SCREEN_UV + distortion_strength * vec2(depth));

    // Calculate the top light color using a smooth transition based on depth
    vec4 top_light = smoothstep(light_start, light_end, depth) * top_color;

    // Combine the screen color, tone color, and top light to produce the final color output
    COLOR = screen_col * tone_color * top_light;
}
