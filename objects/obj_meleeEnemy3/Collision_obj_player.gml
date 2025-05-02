	
	if (damage_cooldown > 0) {
    damage_cooldown--;
	}
	
	if (damage_cooldown <= 0) && (is_attacking){
		global.hp -= attack_damage
		damage_cooldown = 30
	}

	
	
	
	
