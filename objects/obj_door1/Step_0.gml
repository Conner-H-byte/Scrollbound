if (state == "opening_delay") {
    open_timer -= 1;

    if (open_timer <= 0) {
        state = "open";
        image_index = 1;
    }
}
