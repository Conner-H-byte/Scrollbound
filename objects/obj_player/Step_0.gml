//Health
if (health <= 0) {
    show_debug_message("Player died");
    instance_destroy();
}

if (damage_cooldown > 0) {
    damage_cooldown--;
}

// Player Directional movement
// On left-click, set new target
if (mouse_check_button_pressed(mb_left)) {
    move_target_x = mouse_x;
    move_target_y = mouse_y;
    is_moving = true;
}

// Move toward target if active
if (is_moving) {
    var dist = point_distance(x, y, move_target_x, move_target_y);

    if (dist > move_speed) {
        var dir = point_direction(x, y, move_target_x, move_target_y);
        x += lengthdir_x(move_speed, dir);
        y += lengthdir_y(move_speed, dir);
    } else {
        is_moving = false; // Reached destination
    }
}

// Calculate movement direction based on previous position
var dx = x - prev_x;
var dy = y - prev_y;

// Only switch sprite if player is actually moving
if (dx != 0 || dy != 0) {
    var move_angle = point_direction(prev_x, prev_y, x, y);

    if (move_angle >= 45 && move_angle < 135) {
        sprite_index = spr_walkingGuyUp;
    } else if (move_angle >= 135 && move_angle < 225) {
        sprite_index = spr_walkingGuyLeft;
    } else if (move_angle >= 225 && move_angle < 315) {
        sprite_index = spr_walkingGuyDown;
    } else {
        sprite_index = spr_walkingGuyRight;
    }
}

// Update prev_x and prev_y for next frame
prev_x = x;
prev_y = y;


//Dash Ability
if (is_dashing) {
	x += lengthdir_x(dash_speed, dash_dir)
	y += lengthdir_y(dash_speed, dash_dir)
	
	dash_timer--
	if(dash_timer <= 0){
		is_dashing = false
	}
}

if (can_dash && !is_dashing && keyboard_check_pressed(vk_shift)) {
    // Dash in current movement direction
    var dash_distance = 72;
    dash_dir = point_direction(x,y,mouse_x,mouse_y)
	is_dashing = true   
	dash_timer = dash_duration
}
// Fireball
if (can_fireball && keyboard_check_pressed(ord("1"))) {
    var dir = point_direction(x, y, mouse_x, mouse_y);
    var offset = 16;

    // Spawn in front of player so it doesn’t hit self
    var fx = x + lengthdir_x(offset, dir);
    var fy = y + lengthdir_y(offset, dir);

    var fb = instance_create_layer(fx, fy, "Instances", obj_fireball);
    fb.move_dir = dir;
}


// Lightning
if (can_lightning && keyboard_check_pressed(ord("2"))) {
    var base_dir = point_direction(x, y, mouse_x, mouse_y);
    var offset = 16;

    // Center bolt
    var l1 = instance_create_layer(
        x + lengthdir_x(offset, base_dir),
        y + lengthdir_y(offset, base_dir),
        "Instances",
        obj_lightning
    );
    l1.base_dir = base_dir;

    // Left bolt
    var l2 = instance_create_layer(
        x + lengthdir_x(offset, base_dir - 20),
        y + lengthdir_y(offset, base_dir - 20),
        "Instances",
        obj_lightning
    );
    l2.base_dir = base_dir - 30;

    // Right bolt
    var l3 = instance_create_layer(
        x + lengthdir_x(offset, base_dir + 20),
        y + lengthdir_y(offset, base_dir + 20),
        "Instances",
        obj_lightning
    );
    l3.base_dir = base_dir + 30;
}

//Lightning Wall
if (can_lightningWall && keyboard_check_pressed(ord("3"))) {
    instance_create_layer(x, y, "Instances", obj_lightningWall);
}
