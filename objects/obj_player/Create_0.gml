//Health
health = 100
max_health = health
damage_cooldown = 0; // Time before next hit allowed

//Calculate movement direction
prev_x = x;
prev_y = y;

//Movement
move_target_x = x;
move_target_y = y;
move_speed = 6;
is_moving = false;

// Create a custom camera
var cam_w = 700;
var cam_h = 700;

global.my_camera = camera_create_view(0, 0, cam_w, cam_h, 0, -1, -1, -1, -1);
view_set_camera(0, global.my_camera);
view_enabled = true;
view_visible[0] = true;

// player dashing
dash_speed = 8;
dash_duration = 10; // frames the dash lasts
dash_timer = 0;
is_dashing = false;

dash_dir_x = 0;
dash_dir_y = 0;

dash_cooldown_time = 100; // cooldown in frames 
dash_cooldown_timer = 0;
//Enemy Knockback
knockback_x = 0;
knockback_y = 0;
knockback_timer = 0;

//Abilities

	//Dash
	//can_dash = false
	//is_dashing = false
	//dash_dir = 0
	//dash_speed = 15
	//dash_timer = 0
	//dash_duration = 15
	
	//Fireball
	can_fireball = false
	
	//Lightning
	can_lightning = false
	
	//Lightning Wall
	can_lightningWall = false
	
facing = "down"