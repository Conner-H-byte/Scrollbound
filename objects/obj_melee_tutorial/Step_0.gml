// Check for collision with the player's sword (adjust to your sword's object name)
if (instance_exists(obj_sword) && collision_rectangle(x - 10, y - 10, x + 10, y + 10, obj_sword, false, true)) {
    // Reduce hit count by 1
    hit_count -= 1;

    // Temporarily change the enemy's sprite to show damage
    //sprite_index = spr_melee2_damaged;  // Replace with your damage sprite

    // Start the hit timer
    hit_timer = room_speed;  // Set the timer to 1 second (adjust depending on your room speed)

    // Destroy the sword after the hit (if necessary)
    if (instance_exists(obj_sword)) {
        instance_destroy(obj_sword);  // Destroy the sword after collision
    }
}

// If the hit timer is greater than 0, decrease it and reset sprite after 1 second
if (hit_timer > 0) {
    hit_timer -= 1;
    if (hit_timer == 0) {
        //sprite_index = spr_melee2;  // Reset the sprite back to the original
    }
}

// If hit count is zero, destroy the enemy
if (hit_count <= 0) {
    instance_destroy();  // Destroy the enemy object
}