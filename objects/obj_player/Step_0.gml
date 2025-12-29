//Health
if (hp <= 0) {
    show_debug_message("Player died");
    instance_destroy();
}
if (hp <= 0) {
    global.xp_earned = global.xp;

    room_goto(rm_youLose); // Switch to your game over room
}

if (damage_cooldown > 0) {
    damage_cooldown--;
}


// Center the camera on the player
var cam_w = camera_get_view_width(global.my_camera);
var cam_h = camera_get_view_height(global.my_camera);

var cam_x = x - cam_w / 2;
var cam_y = y - cam_h / 2;

camera_set_view_pos(global.my_camera, cam_x, cam_y);

// Movement input (both dashing and not in a finite state machine)

var move_x = 0;
var move_y = 0;

prev_x = x
prev_y = y

// === Dash Ability ===
if (dash_cooldown_timer > 0) {
    dash_cooldown_timer--;
}

if (!global.is_dashing) {
    // Movement input
    if (keyboard_check(vk_left))  move_x = -1;
    if (keyboard_check(vk_right)) move_x = 1;
    if (keyboard_check(vk_up))    move_y = -1;
    if (keyboard_check(vk_down))  move_y = 1;

    // Normalize direction (to handle diagonal movement)
   if ((move_x != 0 || move_y != 0)) {

        var len = point_distance(0, 0, move_x, move_y);
        dash_dir_x = move_x / len;
        dash_dir_y = move_y / len;

        x += dash_dir_x * move_speed;
        y += dash_dir_y * move_speed;

        // Directional sprite handling
        if (abs(dash_dir_x) > abs(dash_dir_y)) {
            facing = (dash_dir_x > 0) ? "right" : "left";
            sprite_index = (dash_dir_x > 0) ? spr_walkingGuyRight : spr_walkingGuyLeft;
        } else {
            facing = (dash_dir_y > 0) ? "down" : "up";
            sprite_index = (dash_dir_y > 0) ? spr_walkingGuyDown : spr_walkingGuyUp;
        }

	
}

    // Dash input
    if ((keyboard_check_pressed(ord("1")) && (dash_cooldown_timer <= 0) && (global.can_dash))) {
        global.is_dashing = true;
        dash_timer = dash_duration;
        dash_cooldown_timer = dash_cooldown_time;
		audio_play_sound(snd_dash, 1, false);
    }
} else {
    // Dash movement
    x += dash_dir_x * dash_speed;
    y += dash_dir_y * dash_speed;

    dash_timer--;
    if (dash_timer <= 0) {
        global.is_dashing = false;
    }
}



// === Fireball Ability ===

// Handle cooldown logic
if (fireball_cooldown > 0) {
    fireball_cooldown -= 1 / room_speed; // Decrease cooldown over time
}

// Determine direction based on player's facing state
var aim_x = 0;
var aim_y = 0;

switch (facing) {
    case "right":
        aim_x = 1;
        aim_y = 0;
        break;
    case "left":
        aim_x = -1;
        aim_y = 0;
        break;
    case "down":
        aim_x = 0;
        aim_y = 1;
        break;
    case "up":
        aim_x = 0;
        aim_y = -1;
        break;
}

// Handle diagonal input (normalized direction)
if (keyboard_check(vk_up) || keyboard_check(vk_down)) {
    if (keyboard_check(vk_left)) {
        aim_x = -1;
    } else if (keyboard_check(vk_right)) {
        aim_x = 1;
    }
}

// Normalize direction if diagonals are pressed (to prevent unintended direction)
if (aim_x != 0 && aim_y != 0) {
    var len = point_distance(0, 0, aim_x, aim_y);
    aim_x /= len;
    aim_y /= len;
}

// Fireball logic (Only allow firing if cooldown is finished)
if(global.can_fireball && keyboard_check_pressed(ord("2")) && fireball_cooldown <= 0) {
    var fireball = instance_create_layer(x, y, "Instances", obj_fireball);
	audio_play_sound(snd_fireBall, 1, false);
    fireball.direction = point_direction(0, 0, aim_x, aim_y);
    fireball.speed = 6;

    fireball_cooldown = fireball_max_cooldown; // Reset cooldown
}



// === Lightning (Based on Facing Direction) ===
if (global.can_lightning && keyboard_check_pressed(ord("3")) && lightning_cooldown <= 0) {
    lightning_cooldown = lightning_max_cooldown;
	audio_play_sound(snd_lightning, 1, false);
    var aim_x = 0;
    var aim_y = 0;

    // Use player's current facing direction
    switch (facing) {
        case "right": aim_x = 1; break;
        case "left":  aim_x = -1; break;
        case "down":  aim_y = 1; break;
        case "up":    aim_y = -1; break;
    }

    // Only spawn if there's a valid direction
    if (aim_x != 0 || aim_y != 0) {
        var len = point_distance(0, 0, aim_x, aim_y);
        aim_x /= len;
        aim_y /= len;

        var base_dir = point_direction(0, 0, aim_x, aim_y);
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
}

if (lightning_cooldown > 0) {
    lightning_cooldown -= 1;
}

//Ice Wall
if (global.can_iceBlast && keyboard_check_pressed(ord("4")) && ice_cooldown <= 0) {
    instance_create_layer(x, y, "Instances", obj_iceBlast);
    ice_cooldown = ice_max_cooldown;
	audio_play_sound(snd_iceWall, 1, false);
}

if (ice_cooldown > 0) {
    ice_cooldown -= 1;
}

// ====== Fibonacci Attack ======
if (global.can_fibonacci && keyboard_check_pressed(ord("5")) && fibonacci_cooldown <= 0) {
    spawning_fibonacci = true; // <-- new flag to say "start spawning!"
    fibonacci_spawn_timer = 0;
    fibonacci_spawn_count = 0;
    fibonacci_cooldown = room_speed * 5; // 5 second cooldown
}

// === Handle spawning over time ===
if (spawning_fibonacci) {
    fibonacci_spawn_timer += 1;

    if (fibonacci_spawn_timer >= 10) { // Every 3 frames, spawn one ball

        // Spawn a ball at the player's position
        var ball = instance_create_layer(x, y, "Instances", obj_fibonacci);
		audio_play_sound(snd_fibonacci_shoot, 1, false);

        // Set ball properties
        ball.index_in_ring = fibonacci_spawn_count; // How far it is from the center
        ball.starting_angle = fibonacci_spawn_count * 137.5; // Golden angle spread

        fibonacci_spawn_count += 1;
        fibonacci_spawn_timer = 0; // Reset timer
    }

    // Check if finished spawning
    if (fibonacci_spawn_count >= fibonacci_max_balls) {
        spawning_fibonacci = false;
    }
}

if (fibonacci_cooldown > 0) {
    fibonacci_cooldown -= 1;
}

// Create sword by pressing "x", and only if one isn't already spawned
if (keyboard_check_pressed(88) && !instance_exists(obj_sword)) {
    // Create the sword instance in front of the player based on their facing direction
    var sword = instance_create_layer(x, y, "Instances", obj_sword);
	audio_play_sound(snd_sword, 1, false);
    sword.direction_facing = facing; // Pass the facing direction
}

// Player Picking up key
if (instance_exists(obj_key) && place_meeting(x, y, obj_key)) {
    // Add functionality for key pickup
    // For example, you can set a variable like 'has_key' to true to signify the player has obtained the key
    global.has_key = true;  // Assuming you have a variable to track if the player has the key
    
    // Destroy the key after it's picked up
    instance_destroy(obj_key);
}


// Reduce cooldown if needed
if (message_cooldown > 0) {
    message_cooldown -= 1;
}

// Check collision with the door
if (place_meeting(x, y, obj_roomNext)) {
    if (obj_roomNext.is_unlocked) {
        room_goto_next();
    } else if (message_cooldown <= 0) {
        show_message("You must complete all tasks before proceeding!");
        message_cooldown = room_speed; // 1 second cooldown before showing again
    }
}

