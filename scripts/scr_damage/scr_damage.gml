function inflict_damage(damage){
	obj_player.hp -= damage
	obj_player.image_blend = c_red;
	obj_player.alarm[0] = 10; 
	if obj_player.hp <= 0 {
		instance_destroy(obj_player)
	}
	

	



	instance_destroy()
}