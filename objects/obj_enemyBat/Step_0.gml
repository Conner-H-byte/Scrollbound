// Only chase if the player exists
if (instance_exists(obj_player)) {
    var dir = point_direction(x, y, obj_player.x, obj_player.y);
    x += lengthdir_x(bat_move_speed, dir);
    y += lengthdir_y(bat_move_speed, dir);
	move_towards_point(obj_player.x, obj_player.y, speed);
}



if (is_slowed) {
    slow_timer -= 1
	bat_move_speed = is_slowed
    if (slow_timer <= 0) {
        is_slowed = false
        bat_move_speed = normal_speed
    }
}
