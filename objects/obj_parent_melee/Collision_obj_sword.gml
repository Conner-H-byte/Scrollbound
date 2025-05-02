

if (hp > 0 && !obj_sword.hasDamaged) {  // Make sure the enemy has health remaining
    hp -= 25; 
	obj_sword.hasDamaged=true
	if(hp < 1){
		instance_destroy()
		instance_create_layer(x, y, "Instances", obj_xpDrop);
	}
}
