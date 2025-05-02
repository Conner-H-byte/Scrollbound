// Set by the player when spawned
hasDamaged=false

image_xscale = .4
image_yscale =.4

zigzag_timer = 0;
zigzag_angle = 25;     // Make it zigzag more dramatically
zigzag_speed = 0.4;    // Zigzag faster
move_speed = 10;

// Fallback if base_dir wasn’t set
if (!variable_instance_exists(id, "base_dir")) {
    base_dir = direction;
}