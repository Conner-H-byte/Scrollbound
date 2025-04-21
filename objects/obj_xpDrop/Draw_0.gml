if (lifetime < blink_start) {
    // Blinking effect: only draw on even frames
    if (lifetime mod 10 < 5) {
        draw_self();
    }
} else {
    // Normal
    draw_self();
}
