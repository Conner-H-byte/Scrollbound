if(pickup_delay <= 0){
	// Give player the dash ability
	other.can_fireball = true;

	// Destroy the scroll
	instance_destroy();
}