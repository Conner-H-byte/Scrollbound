// Decrease spawn timer every step
spawn_timer -= 1;


// Check if it's time to spawn a bat (timer is done)
if spawn_timer <= 0 {
    // Random angle (in degrees) to spawn the bat in a random direction
    var angle = random(360);  // Angle between 0 and 360 degrees
    
    // Spawn position around the spawner (circle with the defined radius)
    var spawn_x = x + lengthdir_x(spawn_radius, angle);  // X position of spawn
    var spawn_y = y + lengthdir_y(spawn_radius, angle);  // Y position of spawn
    
    // Spawn the bat at the calculated position
    instance_create_layer(spawn_x, spawn_y, "Instances", obj_meleeEnemy1);
	
    
    // Reset the spawn timer to control the spawn rate
    spawn_timer = spawn_interval;
}
