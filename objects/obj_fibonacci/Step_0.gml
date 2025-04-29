// Spiral growth
spiral_radius += spiral_radius_speed; // expand outward
spiral_angle += spiral_spin_speed;     // rotate around

// Always follow the player center
var center_x = target_player.x;
var center_y = target_player.y;

// Update this ball's position based on the spiral math
x = center_x + lengthdir_x(spiral_radius, spiral_angle);
y = center_y + lengthdir_y(spiral_radius, spiral_angle);


part_emitter_region(ps_fibonacci, em_fibonacci, x, x, y, y, ps_shape_rectangle, ps_distr_linear);
part_emitter_burst(ps_fibonacci, em_fibonacci, pt_fibonacci, 1);