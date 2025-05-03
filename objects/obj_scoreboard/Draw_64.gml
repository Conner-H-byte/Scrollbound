
if instance_exists(obj_player) {
	var health_percent = (obj_player.hp /700) * 100;
	draw_healthbar(8,8,256,32,health_percent,c_black,c_red,c_red,0,true,true)
}