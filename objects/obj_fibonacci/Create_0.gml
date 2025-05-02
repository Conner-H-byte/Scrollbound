hasDamaged=false

if (!variable_instance_exists(self, "index_in_ring")) index_in_ring = 0;
if (!variable_instance_exists(self, "starting_angle")) starting_angle = 0;

spiral_radius = sqrt(index_in_ring) * 6; // starting radius depends on spawn order
spiral_angle = starting_angle;            // starting angle
spiral_radius_speed = 1.8;                 // how fast the spiral expands
spiral_spin_speed = 5;                     // how fast it rotates

target_player = obj_player; // make sure it's linked to the player


// === Particle system creation ===
ps_fibonacci = part_system_create(); // Create particle system
part_system_depth(ps_fibonacci, depth + 1); // Make particles appear above the object

pt_fibonacci = part_type_create(); // Create particle type

// Configure the particle type
part_type_shape(pt_fibonacci, pt_shape_flare); // Or pt_shape_pixel, pt_shape_spark, etc.
part_type_size(pt_fibonacci, 0.2, .5, 0, .2);
part_type_color3(pt_fibonacci, c_white, c_yellow, c_orange);
part_type_alpha3(pt_fibonacci, 1, 0.5, 0);
part_type_life(pt_fibonacci, 15, 30); // Short life
part_type_speed(pt_fibonacci, 0.5, 2, 0, 0);
part_type_direction(pt_fibonacci, 0, 360, 0, 15);
part_type_gravity(pt_fibonacci, 0, 270);




em_fibonacci = part_emitter_create(ps_fibonacci);
part_emitter_region(ps_fibonacci, em_fibonacci, x, x, y, y, ps_shape_ellipse, ps_distr_linear);

