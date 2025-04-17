//Health
if (health <= 0) {
    show_debug_message("Player died");
    instance_destroy();
}

if (damage_cooldown > 0) {
    damage_cooldown--;
}

x = clamp(x,87,1810)
y = clamp(y,48,990)

// movement input(both dashing and not in a finite state machine)
// Handle cooldown timer
if (dash_cooldown_timer > 0) {
    dash_cooldown_timer--;
}

var move_x = 0;
var move_y = 0;

if (!is_dashing) {
    if (keyboard_check(vk_left)) {
		sprite_index = spr_walkingGuyLeft
		facing = "left";
        move_x = -2;
        move_y = 0;
    } else if (keyboard_check(vk_right)) {
		sprite_index = spr_walkingGuyRight
		facing = "right";
        move_x = 2;
        move_y = 0;
    } else if (keyboard_check(vk_up)) {
		sprite_index = spr_walkingGuyUp
		facing = "up";
        move_y = -2;
        move_x = 0;
    } else if (keyboard_check(vk_down)) {
		sprite_index = spr_walkingGuyDown
		facing = "down";
        move_y = 2;
        move_x = 0;
    }
    
    // Store direction for dashing
    if (move_x != 0 || move_y != 0) {
        dash_dir_x = move_x;
        dash_dir_y = move_y;
    }
    
    // Movement 
    x += move_x * 2; // normal move speed
    y += move_y * 2;
}

// Dash control (90 corresponds to "z" key pressed)
if (keyboard_check_pressed(90) && !is_dashing && dash_cooldown_timer <= 0) {
    is_dashing = true;
    dash_timer = dash_duration;
	dash_cooldown_timer = dash_cooldown_time; // start cooldown
}

// Dash behavior
if (is_dashing) {
    x += dash_dir_x * dash_speed;
    y += dash_dir_y * dash_speed;
    
    dash_timer--;
    
    if (dash_timer <= 0) {
        is_dashing = false;
    }
}

// Center the camera on the player
var cam_w = camera_get_view_width(global.my_camera);
var cam_h = camera_get_view_height(global.my_camera);

var cam_x = x - cam_w / 2;
var cam_y = y - cam_h / 2;

camera_set_view_pos(global.my_camera, cam_x, cam_y);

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

for (var i = 0; i < 256; i++) {
    if (keyboard_check_pressed(i)) {
        show_debug_message("Key code pressed: " + string(i));
    }
}

// Create sword by pressing "x", and only if one isn't already spawned
if (keyboard_check_pressed(88) && !instance_exists(obj_sword)) {
    // Create the sword instance in front of the player based on their facing direction
    var sword = instance_create_layer(x, y, "Instances", obj_sword);
    sword.direction_facing = facing; // Pass the facing direction
}
