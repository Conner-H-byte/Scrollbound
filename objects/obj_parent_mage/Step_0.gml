/*// Define the movement variables
var _hor = clamp(target_x - x, -1, 1);
var _ver = clamp(target_y - y, -1, 1);

// Move the enemy
move_and_collide(_hor * move_speed, _ver * move_speed, [tilemap, obj_parent_melee]);

// Change the sprite based on direction only if the enemy is moving
if (_hor != 0 || _ver != 0) {
    if (_hor > 0) {
        // Facing right
        sprite_index = sprite_right;
    } else if (_hor < 0) {
        // Facing left
        sprite_index = sprite_left;
    } else if (_ver > 0) {
        // Facing down
        sprite_index = sprite_down;
    } else if (_ver < 0) {
        // Facing up
        sprite_index = sprite_up;
    }
} else {
    // Set to a standing sprite (optional)
    sprite_index = sprite_down; // Change this to the sprite you want when standing still
}
*/

// Define the movement variables
var _hor = target_x - x;
var _ver = target_y - y;

// Move the enemy
move_and_collide(clamp(_hor, -1, 1) * move_speed, clamp(_ver, -1, 1) * move_speed, [tilemap, obj_parent_melee]);

// Check for movement
if (_hor != 0 || _ver != 0) {
    if (abs(_hor) > abs(_ver)) {
        // More horizontal movement
        if (_hor > 0) {
            // Facing right
            sprite_index = sprite_right;
        } else {
            // Facing left
            sprite_index = sprite_left;
        }
    } else {
        // More vertical movement
        if (_ver > 0) {
            // Facing down
            sprite_index = sprite_down;
        } else {
            // Facing up
            sprite_index = sprite_up;
        }
    }
} else {
    // Enemy is standing still
    sprite_index = sprite_left; // Change this to your standing sprite
}
