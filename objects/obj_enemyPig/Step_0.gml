// Only chase if the player exists
if (instance_exists(obj_player)) {
    var dir = point_direction(x, y, obj_player.x, obj_player.y);
    x += lengthdir_x(move_speed, dir);
    y += lengthdir_y(move_speed, dir);
	
	shoot_timer -= 1

	if (shoot_timer <= 0){
		shoot_timer = shoot_interval
	
		// Create attack
		var pigAttack = instance_create_layer(x, y, "Instances", obj_pigAttack);

	pigAttack.direction = point_direction(x, y, obj_player.x, obj_player.y);
	}
}


