distance_to_light = 250
animation_speed = 0.2

// === Particle system creation for torch ===
ps_torch = part_system_create();
part_system_depth(ps_torch, depth - 1); // Appear above the torch

pt_torchSmoke = part_type_create();

// === Configure tiny smoke particle ===
part_type_shape(pt_torchSmoke, pt_shape_flare);
part_type_size(pt_torchSmoke, 0.05, 0.1, 0, 0); // Tiny puff
part_type_color3(pt_torchSmoke, c_gray, c_ltgray, c_white);
part_type_alpha3(pt_torchSmoke, 0.4, 0.2, 0); // Fades out
part_type_life(pt_torchSmoke, 20, 40);
part_type_speed(pt_torchSmoke, 0.2, 0.4, 0, 0);
part_type_direction(pt_torchSmoke, 80, 100, 0, 10);
part_type_gravity(pt_torchSmoke, -0.01, 270); // Float upward

// === Create emitter ===
em_torch = part_emitter_create(ps_torch);
part_emitter_region(ps_torch, em_torch, x, x, y, y, ps_shape_ellipse, ps_distr_gaussian);
