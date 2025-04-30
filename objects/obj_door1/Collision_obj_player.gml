if (state == "closed" && global.has_key) {
    state = "opening_delay";
    open_timer = 160; //
}
else if (state == "open") {
    room_goto_next();
	global.has_key = false;
}
