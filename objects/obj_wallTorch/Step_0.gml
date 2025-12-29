var player = instance_nearest(x, y, obj_player);

if (player != noone && point_distance(x, y, obj_player.x, obj_player.y) < distance_to_light) {
    // Turn on torch animation
    image_speed = animation_speed;
    if (image_index < 1) image_index = 1;
    if (image_index >= 4) image_index = 1;

    // Emit smoke particles
    part_emitter_region(ps_torch, em_torch, x, x, y - 6, y - 6, ps_shape_rectangle, ps_distr_linear);
    part_emitter_burst(ps_torch, em_torch, pt_torchSmoke, 1);
} else {
    // Turn off
    image_index = 0;
    image_speed = 0;
}
