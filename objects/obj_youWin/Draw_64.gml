var screen_w = display_get_gui_width();
var screen_h = display_get_gui_height();

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_top);


// Optional: Pull XP / kills from globals
draw_set_valign(fa_middle);
draw_text(screen_w / 2, 250, "XP Earned: " + string(global.xp_earned));

// Footer
draw_set_valign(fa_bottom);
draw_text(screen_w / 2, screen_h - 100, "Press R to Restart");

draw_set_valign(fa_bottom);
draw_text(screen_w / 2, screen_h - 10, "Programmer: Jaden Peterkin | Producer: Brandon Bailey | Designer: Conner Hansen | Artist: Luis Lozada");