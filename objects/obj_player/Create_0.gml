//Health
hp = 100
max_hp = hp
damage_cooldown = 0; // Time before next hit allowed

//Calculate movement direction
prev_x = x;
prev_y = y;

//Movement
move_target_x = x;
move_target_y = y;
move_speed = 5;
is_moving = false;

// Create a custom camera
var cam_w = 600;
var cam_h = 600;

global.my_camera = camera_create_view(0, 0, cam_w, cam_h, 0, -1, -1, -1, -1);
view_set_camera(0, global.my_camera);
view_enabled = true;
view_visible[0] = true;

//Abilities

	// Dash ability
	facing = "down";  // Default facing direction
	dash_dir_x = 0;   // Dash direction X (0 initially)
	dash_dir_y = 1;   // Dash direction Y (downwards initially)

	dash_cooldown = 0;
	dash_speed = 8;
	dash_duration = 30; // frames the dash lasts
	dash_timer = 0;


	dash_cooldown_time = 100; // cooldown in frames
	dash_cooldown_timer = 0;
	
	//Fireball
	fireball_cooldown = 0;
	fireball_max_cooldown = 0.5; // adjust as needed

	
	//Lightning
	lightning_cooldown = 0
	lightning_max_cooldown = 180
	
	//Ice Wall
	ice_cooldown = 0;
	ice_max_cooldown = 240; // 4 seconds
	
	//Fibonacci
	fibonacci_cooldown = 0;
	fibonacci_max_cooldown = 300
	
	spawning_fibonacci = false
	fibonacci_spawn_timer = 0
	fibonacci_spawn_count = 0
	fibonacci_max_balls = 20


//room
message_cooldown = 0;
