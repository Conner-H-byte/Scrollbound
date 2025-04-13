var bar_w = 200;
var bar_h = 16;
var bar_x = 20;
var bar_y = 20;

// Background
draw_set_color(c_gray);
draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

// Health fill
draw_set_color(c_red);
draw_rectangle(bar_x, bar_y, bar_x + (bar_w * (health / max_health)), bar_y + bar_h, false);

// Health text
draw_set_color(c_white);
draw_text(bar_x, bar_y - 18, "Health: " + string(health));
