prev_x = x;
prev_y = y;
// Only chase if the player exists
if (instance_exists(obj_player) && !is_attacking) {
    var dir = point_direction(x, y, obj_player.x, obj_player.y);
    x += lengthdir_x(enemy1_move_speed, dir);
    y += lengthdir_y(enemy1_move_speed, dir);
	
	if (place_meeting(x, y, obj_WallSolid)) {
        x = prev_x;
        y = prev_y;
    }
}

if (is_slowed) {
    slow_timer -= 1
	enemy1_move_speed = slowed_speed
    if (slow_timer <= 0) {
        is_slowed = false
        enemy1_move_speed = normal_speed
    }
}

// Cooldown timer for attacks
if (attack_timer > 0) {
    attack_timer -= 1;
}

// Check distance to the player
var _dist = point_distance(x, y, obj_player.x, obj_player.y);
if (_dist <= attack_range && attack_timer <= 0 && !is_attacking) {
    is_attacking = true;
    attack_timer = attack_cooldown; // Reset cooldown timer
    sprite_index = spr_enemyMelee1Attack; // Change sprite to attack animation
    image_index = 0; // Reset animation frame
    image_speed = 0.15; // Speed up the animation for attack
    speed = 0; // Stop moving while attacking
}

// Handling attack completion and cooldown
if (is_attacking) {
    if (image_index >= sprite_get_number(sprite_index) - 1) {
        is_attacking = false;
        sprite_index = spr_enemyMeleeWalkRight; // Return to walk sprite after attacking
        image_speed = 0.2;
        enemy1_move_speed = normal_speed // Resume normal speed after attack
    }
} else {
    // Normal walking behavior
    image_speed = 0.15; // Normal walking animation speed
    move_towards_point(obj_player.x, obj_player.y, speed);
}


