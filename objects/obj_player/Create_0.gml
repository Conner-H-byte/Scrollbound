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


//Enemy Knockback
knockback_x = 0;
knockback_y = 0;
knockback_timer = 0;

//Abilities

	//Dash
	can_dash = false
	is_dashing = false
	dash_dir = 0
	dash_speed = 15
	dash_timer = 0
	dash_duration = 15
	
	//Fireball
	can_fireball = false
	
	//Lightning
	can_lightning = false
	
	//Lightning Wall
	can_lightningWall = false