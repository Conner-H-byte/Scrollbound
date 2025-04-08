
// Player Directional movement
if (keyboard_check(ord("W"))) {
    y -= player_speed;
}

if (keyboard_check(ord("S"))) {
    y += player_speed;
}
if (keyboard_check(ord("A"))) {
    x -= player_speed;
}
if (keyboard_check(ord("D"))) {
    x += player_speed;
}

if (player_health <= 0){
	show_message("You died!");
	game_restart();
}

