image_xscale = x_scale; 
image_yscale = y_scale;

fire_rate = firerate
timer = 0

target_x = x;
target_y = y;

alarm[0] = 60;

path_start(path,move_speed,path_action_restart,true)

tilemap = layer_tilemap_get_id("dungeonWalls");