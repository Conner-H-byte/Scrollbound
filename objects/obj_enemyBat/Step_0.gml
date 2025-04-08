var dx = obj_player.x - x;
var dy = obj_player.y -y;

var dist = point_distance(x, y, obj_player.x, obj_player.y);

if (dist > 5){
	var move_speed = 2;
	x += (dx / dist) * move_speed;
	y += (dy / dist) * move_speed;
}