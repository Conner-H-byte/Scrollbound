// === SHARED LAYOUT CONFIG ===
var total_slots = 5;
var icon_size = 48;
var spacing = 10;

var total_width = total_slots * icon_size + (total_slots - 1) * spacing;
var start_x = (display_get_gui_width() - total_width) / 2;
var base_y = display_get_gui_height() - 80; // icon row Y

var key_labels = ["1", "2", "3", "4", "5"];

var player = instance_exists(obj_player) ? instance_find(obj_player, 0) : noone;
if (player == noone) exit;


// === HEALTH BAR ===
/*if (obj_player.hp > 0) {
    var bar_w = 200;  // Bar width
    var bar_h = 16;   // Bar height
    var bar_x = 20;   // X position of the bar
    var bar_y = 20;   // Y position of the bar

    // Draw the background of the health bar
    draw_set_color(c_gray);
    draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

    // Draw the filled part of the health bar (based on current health)
    draw_set_color(c_red);
    draw_rectangle(bar_x, bar_y, bar_x + (bar_w * (obj_player.hp / hp)), bar_y + bar_h, false);

    // Draw the health text above the bar
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text(bar_x, bar_y - 18, "Health: " + string(obj_player.hp));
}*/

// === ABILITY ICONS ===
for (var slot_index = 0; slot_index < total_slots; slot_index++) {
    var icon_x = start_x + slot_index * (icon_size + spacing);
    var icon_y = base_y;

    // === Ability-specific logic
    var can_use = false;
    var is_on_cd = false;
    var sprite = -1;
    var cd = 0;
    var max_cd = 1;

    switch (slot_index) {
        case 0: can_use = global.can_dash;         is_on_cd = obj_player.dash_cooldown_timer > 0;         sprite = spr_ability_dash;         cd = player.dash_cooldown_timer;         max_cd = player.dash_cooldown_time; break;
        case 1: can_use = global.can_fireball;     is_on_cd = obj_player.fireball_cooldown > 0;           sprite = spr_ability_fireball;     cd = player.fireball_cooldown;     max_cd = player.fireball_max_cooldown; break;
        case 2: can_use = global.can_lightning;    is_on_cd = obj_player.lightning_cooldown > 0;          sprite = spr_ability_lightning;    cd = player.lightning_cooldown;    max_cd = player.lightning_max_cooldown; break;
        case 3: can_use = global.can_iceBlast;     is_on_cd = obj_player.ice_cooldown > 0;                sprite = spr_ability_ice;          cd = player.ice_cooldown;          max_cd = player.ice_max_cooldown; break;
        case 4: can_use = global.can_fibonacci;    is_on_cd = obj_player.fibonacci_cooldown > 0 ;         sprite = spr_ability_fibonacci;    cd = player.fibonacci_cooldown;     max_cd = player.fibonacci_max_cooldown; 
    }

    if (can_use) {
        // === Cooldown Bar
        var bar_w = icon_size;
        var bar_h = 6;
        var bar_offset_x = -24;
        var bar_offset_y = -28;
        var bar_x = icon_x + bar_offset_x;
        var bar_y = icon_y + bar_offset_y - bar_h;

        draw_set_color(c_lime);
        draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

        if (is_on_cd) {
            var pct = cd / max_cd;
            draw_set_color(c_gray);
            draw_rectangle(bar_x, bar_y, bar_x + (bar_w * pct), bar_y + bar_h, false);
        }

        // === Icon
        if (is_on_cd) {
            draw_sprite_ext(sprite, 0, icon_x, icon_y, 1, 1, 0, c_gray, 0.5);
        } else {
            draw_sprite_ext(sprite, 0, icon_x, icon_y, 1, 1, 0, c_white, 1);
        }

        // === Cooldown Text
        if (is_on_cd) {
            var cd_text = ceil(cd / room_speed);
            draw_set_halign(fa_center);
            draw_set_valign(fa_top);
            draw_set_color(c_white);
            draw_text(icon_x + icon_size / 2, icon_y + icon_size + 4, string(cd_text));
        }

        // === Key Label
        draw_set_halign(fa_left);
        draw_set_valign(fa_bottom);
        draw_set_color(c_white);
        draw_text(icon_x + 4, icon_y + icon_size - 4, key_labels[slot_index]);
    }
}


// XP Counter
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(20, 50, "XP: " + string(global.xp));

