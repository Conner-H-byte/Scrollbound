/*if (wave == 1) {
    // Spawn Melee Enemies (5 obj_melee3)
    if (wave_spawned < wave_enemy_count) {
        instance_create_layer(random(room_width), random(room_height), "Instances", obj_melee3);
        wave_spawned += 1;
    }
} else if (wave == 2) {
    // Spawn Mage Enemies (5 obj_mage3)
    if (wave_spawned < wave_enemy_count) {
        instance_create_layer(random(room_width), random(room_height), "Instances", obj_mage3);
        wave_spawned += 1;
    }
} else if (wave == 3) {
    // Spawn a combination of Melee and Mage Enemies (5 total, random mix of both)
    if (wave_spawned < wave_enemy_count) {
        if (random(1) < 0.5) {
            // 50% chance to spawn a melee enemy
            instance_create_layer(random(room_width), random(room_height), "Instances", obj_melee3);
        } else {
            // 50% chance to spawn a mage enemy
            instance_create_layer(random(room_width), random(room_height), "Instances", obj_mage3);
        }
        wave_spawned += 1;
    }
} else if (wave == 4 && !final_boss_spawned) {
    // Spawn Final Boss (obj_kaladir) after all waves are completed
    instance_create_layer(random(room_width), random(room_height), "Instances", obj_kaladir);
    final_boss_spawned = true;
}

// Check if all enemies in the current wave are defeated
if (wave == 1 && !instance_exists(obj_melee3)) {
    wave = 2; // Move to Mage Wave
    wave_spawned = 0; // Reset spawn counter for the new wave
} else if (wave == 2 && !instance_exists(obj_mage3)) {
    wave = 3; // Move to Combined Wave
    wave_spawned = 0;
} else if (wave == 3 && !instance_exists(obj_melee3) && !instance_exists(obj_mage3)) {
    wave = 4; // Move to Final Boss Wave
    wave_spawned = 0;
}*/

// Define a radius for spawning (adjust the value for the size of the area)
var spawn_radius = 200; // Radius within which enemies will spawn

if (wave == 1) {
    // Spawn Melee Enemies (5 obj_melee3)
    if (wave_spawned < wave_enemy_count) {
        var spawn_x = x + random_range(-spawn_radius, spawn_radius);
        var spawn_y = y + random_range(-spawn_radius, spawn_radius);

        // Ensure that the spawned position is within the radius (for circular area)
        if (point_distance(x, y, spawn_x, spawn_y) <= spawn_radius) {
            instance_create_layer(spawn_x, spawn_y, "Instances", obj_melee3);
            wave_spawned += 1;
        }
    }
} else if (wave == 2) {
    // Spawn Mage Enemies (5 obj_mage3)
    if (wave_spawned < wave_enemy_count) {
        var spawn_x = x + random_range(-spawn_radius, spawn_radius);
        var spawn_y = y + random_range(-spawn_radius, spawn_radius);

        // Ensure that the spawned position is within the radius (for circular area)
        if (point_distance(x, y, spawn_x, spawn_y) <= spawn_radius) {
            instance_create_layer(spawn_x, spawn_y, "Instances", obj_mage3);
            wave_spawned += 1;
        }
    }
} else if (wave == 3) {
    // Spawn a combination of Melee and Mage Enemies (5 total, random mix of both)
    if (wave_spawned < wave_enemy_count) {
        var spawn_x = x + random_range(-spawn_radius, spawn_radius);
        var spawn_y = y + random_range(-spawn_radius, spawn_radius);

        // Ensure that the spawned position is within the radius (for circular area)
        if (point_distance(x, y, spawn_x, spawn_y) <= spawn_radius) {
            if (random(1) < 0.5) {
                // 50% chance to spawn a melee enemy
                instance_create_layer(spawn_x, spawn_y, "Instances", obj_melee3);
            } else {
                // 50% chance to spawn a mage enemy
                instance_create_layer(spawn_x, spawn_y, "Instances", obj_mage3);
            }
            wave_spawned += 1;
        }
    }
} else if (wave == 4 && !final_boss_spawned) {
    // Spawn Final Boss (obj_kaladir) after all waves are completed
    var spawn_x = x + random_range(-spawn_radius, spawn_radius);
    var spawn_y = y + random_range(-spawn_radius, spawn_radius);

    // Ensure that the spawned position is within the radius (for circular area)
    if (point_distance(x, y, spawn_x, spawn_y) <= spawn_radius) {
        instance_create_layer(spawn_x, spawn_y, "Instances", obj_kaladir);
        final_boss_spawned = true;
    }
}

// Check if all enemies in the current wave are defeated
if (wave == 1 && !instance_exists(obj_melee3)) {
    wave = 2; // Move to Mage Wave
    wave_spawned = 0; // Reset spawn counter for the new wave
} else if (wave == 2 && !instance_exists(obj_mage3)) {
    wave = 3; // Move to Combined Wave
    wave_spawned = 0;
} else if (wave == 3 && !instance_exists(obj_melee3) && !instance_exists(obj_mage3)) {
    wave = 4; // Move to Final Boss Wave
    wave_spawned = 0;
}