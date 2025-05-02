if (hp > 0 && !obj_lightning.hasDamaged) {  // Make sure the enemy has health remaining
    hp -= other.dmg; 
	obj_lightning.hasDamaged=true
	instance_destroy(other)
	if(hp < 1){
		instance_destroy()
		instance_create_layer(x, y, "Instances", obj_xpDrop);
	}
}