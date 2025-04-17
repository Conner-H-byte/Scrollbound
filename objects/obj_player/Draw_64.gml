// Health bar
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
	
// Dash bar
	var dashbar_w = 200;
	var dashbar_h = 10;
	var dashbar_x = bar_x;
	var dashbar_y = bar_y + bar_h + 15; // 15 pixels below health bar
	
	// Background
	draw_set_color(c_lime);
	draw_rectangle(dashbar_x, dashbar_y, dashbar_x + dashbar_w, dashbar_y + dashbar_h, false);
	
	// Dash bar fill (only draw if on cooldown)
	if (dash_cooldown_timer > 0) {
		var dash_fill = (dash_cooldown_timer / dash_cooldown_time);
		draw_set_color(c_gray);
		draw_rectangle(dashbar_x, dashbar_y, dashbar_x + (dashbar_w * dash_fill), dashbar_y + dashbar_h, false);
	}
	
	// dash text
	draw_set_color(c_white);
	draw_text(dashbar_x, dashbar_y - 18, "Dash cooldown: " + string(dash_cooldown_timer));
	
