if(instance_exists(obj_player) && distance_to_object(obj_player) < distance_to_player){
	path_end()
	
	target_x = obj_player.x;
	target_y = obj_player.y;
	
	timer += 1;

	/*if (timer >= fire_rate) {
	    spell = instance_create_layer(x, y, "Instances", obj_mage1_spell);
		spell.direction = point_direction(x, y, obj_player.x, obj_player.y);
		spell.speed = 6;
	    timer = 0; 
	}*/
	var spell = instance_create_layer(x, y, "Instances", obj_miniboss1_projectile);
    spell.direction = point_direction(x, y, obj_player.x, obj_player.y);
    spell.speed = 6;
}
	
 else{
	target_x = random_range(xstart - 100, xstart + 100);
	target_y = random_range(ystart - 100, ystart +100);
}

alarm[0] = 60;