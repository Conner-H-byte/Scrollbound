// Only unlock if not already unlocked
if (!is_unlocked) {
    // Check each condition carefully and individually
    var vase_ok       = instance_exists(obj_tutorial_vase) && obj_tutorial_vase.broken;
    var vase_dash_ok  = instance_exists(obj_tutorial_vase_dash) && obj_tutorial_vase_dash.broken;
    var vase_fb_ok    = instance_exists(obj_tutorial_vase_Fireball) && obj_tutorial_vase_Fireball.broken;
    var vase_lt_ok    = instance_exists(obj_tutorial_vase_Lightning) && obj_tutorial_vase_Lightning.broken;
    var vase_ice_ok   = instance_exists(obj_tutorial_vase_IceBlast) && obj_tutorial_vase_IceBlast.broken;
    var melee_ok      = !instance_exists(obj_melee_tutorial); // means defeated
    var miniboss_ok   = !instance_exists(obj_miniBoss_tutorial); // means defeated
	var key_collected = !instance_exists(obj_key); // Player picked up the key

    if (vase_ok && vase_dash_ok && vase_fb_ok && vase_lt_ok && vase_ice_ok && melee_ok && miniboss_ok && key_collected) {
        is_unlocked = true;
        sprite_index = spr_door_open;
    }
}







