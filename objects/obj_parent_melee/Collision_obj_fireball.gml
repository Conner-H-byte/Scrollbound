if (hp > 0 && !obj_fireball.hasDamaged) {  // Make sure the enemy has health remaining
    hp -= other.dmg; 
	obj_fireball.hasDamaged=true
	instance_destroy(other)
	if(hp < 1){
		instance_destroy()
		instance_create_layer(x, y, "Instances", obj_xpDrop);
	}
}