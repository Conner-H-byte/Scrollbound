var xp_roll = choose(5,10,25)
xp_amount = xp_roll

switch (xp_amount){
	case 5: sprite_index = spr_xp5; break;
	case 10: sprite_index = spr_xp10; break;
    case 25: sprite_index = spr_xp25; break;
}
pickup_radius = 100;
xp_speed = 2
lifetime = 500
blink_start = 240