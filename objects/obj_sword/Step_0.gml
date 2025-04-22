// Ensure the sword follows the player
if (instance_exists(obj_player)) {
    // Follow the player based on the direction they are facing
    switch (direction_facing) {
        case "left":
            x = obj_player.x - 20;  // Offset to the left of the player
            y = obj_player.y;       // Same Y position as player
            break;

        case "right":
            x = obj_player.x + 18;  // Offset to the right of the player
            y = obj_player.y;       // Same Y position as player
            break;

        case "up":
            x = obj_player.x;       // Same X position as player
            y = obj_player.y - 32;  // Offset above the player
            break;

        case "down":
            x = obj_player.x;       // Same X position as player
            y = obj_player.y + 38;  // Offset below the player
            break;
    }
}

// Sword swinging animation logic (example)
if (!initialized) {
    initialized = true; // Only set the sprite once

    switch (direction_facing) {
        case "left":
            sprite_index = spr_swing;
            image_angle = 180;
            break;
        case "right":
            sprite_index = spr_swing;
            image_angle = 0;
            break;
        case "up":
            sprite_index = spr_swing;
            image_angle = 90;
            break;
        case "down":
            sprite_index = spr_swing;
            image_angle = 270;
            break;
    }
}

// Optionally, handle sword swing timer or behavior (e.g., destroy sword after swing)