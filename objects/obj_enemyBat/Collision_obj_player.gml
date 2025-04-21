	
	if (damage_cooldown > 0) {
    damage_cooldown--;
	}
	
	if (damage_cooldown <= 0){
		obj_player.health -= 5
		damage_cooldown = 30
		instance_destroy()
	}

    // Camera shake
    global.shake_timer = .5;
    global.shake_magnitude = 5;
	
    show_debug_message("Bat hit player. Health: " + string(health));
	
	
	
