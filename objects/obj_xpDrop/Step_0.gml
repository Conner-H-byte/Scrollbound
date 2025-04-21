lifetime -= 1

if (instance_exists(obj_player)) {
    var dist = point_distance(x, y, obj_player.x, obj_player.y);

    // Only move toward player if within pickup radius
    if (dist < pickup_radius) {
        move_towards_point(obj_player.x, obj_player.y, xp_speed);

        // Collect when very close
        if (dist < 12) {
            obj_player.xp += xp_amount;
            instance_destroy();
        }
    }
}

if(lifetime <= 0){
	instance_destroy();
}