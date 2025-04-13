zigzag_timer += zigzag_speed;

var sway = sin(zigzag_timer) * zigzag_angle;
var move_dir = base_dir + sway;

x += lengthdir_x(move_speed, move_dir);
y += lengthdir_y(move_speed, move_dir);

image_angle = move_dir; // Optional: make it rotate with movement
