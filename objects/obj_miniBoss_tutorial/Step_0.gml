// Check for collision with the player's sword
if (instance_exists(obj_sword) && collision_rectangle(x - 20, y - 20, x + 20, y + 20, obj_sword, false, true)) {
    hit_count -= 1;

    //sprite_index = spr_miniBoss1_damage;
    hit_timer = room_speed;

    // Destroy the colliding sword instance
    var sword = instance_place(x, y, obj_sword);
    if (sword != noone) {
        with (sword) {
            instance_destroy();
        }
    }
}

// Handle sprite reset after damage
if (hit_timer > 0) {
    hit_timer -= 1;
    if (hit_timer == 0) {
     //   sprite_index = spr_miniBoss1;
    }
}

// Destroy miniboss and drop key
if (hit_count <= 0) {
    instance_create_layer(x, y, "Instances", obj_key);
    instance_destroy();
}