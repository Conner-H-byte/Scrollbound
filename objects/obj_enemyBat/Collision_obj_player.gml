	
	if (damage_cooldown > 0) {
    damage_cooldown--;
	}
	
	if (damage_cooldown <= 0){
		health -= 5
		damage_cooldown = 30
	}

    // Camera shake
    global.shake_timer = .5;
    global.shake_magnitude = 5;
	
    show_debug_message("Bat hit player. Health: " + string(health));
	
