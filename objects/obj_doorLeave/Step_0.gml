if (state == "opening_delay") {
    open_timer -= 1;
	
	image_speed = .5; // Set speed to play animation
	
    if (image_index < 1) image_index = 1; // Start at beginning of animation

    if (open_timer <= 0) {
        state = "open";
        image_index = 1;
    }
}
