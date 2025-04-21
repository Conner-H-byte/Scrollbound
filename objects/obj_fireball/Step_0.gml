x += lengthdir_x(speed, direction);
y += lengthdir_y(speed, direction);

// Destroy on hitting wall
if (place_meeting(x, y, obj_Wall)) {
    instance_destroy();
}

