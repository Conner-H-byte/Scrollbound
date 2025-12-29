if (state == "closed") {
    state = "opening_delay";
    open_timer = 160; //
}
else if (state == "open") {
    room_goto_next();
}
