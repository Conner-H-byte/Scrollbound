// Grow
image_xscale += grow_speed;
image_yscale += grow_speed;

// Get scaled size
var scaled_width = sprite_width * image_xscale;
var scaled_height = sprite_height * image_yscale;

// If it’s bigger than screen, start lingering phase
if (!lingering && (scaled_width > display_get_width() || scaled_height > display_get_height())) {
    lingering = true;
}

// Start fade out once it's in lingering phase
if (lingering) {
    linger_timer -= 1;
    image_alpha = lerp(image_alpha, 0, 0.05);
    
    if (linger_timer <= 0) {
        instance_destroy();
    }
}
