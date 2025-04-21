// ✅ Validate number of vases
if (num_vases <= 0) {
    show_debug_message("Spawner aborted: num_vases is 0 or less.");
    exit;
}

// ✅ Choose a random index for the scroll-holding vase
var scroll_index = irandom(num_vases - 2);

// ✅ Loop through each vase to spawn
for (var i = 0; i < num_vases; i++) {
    // Make sure area_x2 > area_x1 and area_y2 > area_y1
    var spawn_x = irandom_range(min(area_x1, area_x2), max(area_x1, area_x2));
    var spawn_y = irandom_range(min(area_y1, area_y2), max(area_y1, area_y2));

    var vase = instance_create_layer(spawn_x, spawn_y, "Instances", obj_vase);

    if (!instance_exists(vase)) {
        show_debug_message("Failed to spawn vase at " + string(spawn_x) + "," + string(spawn_y));
        continue;
    }

    // ✅ Assign scroll to one vase only
    vase.contains_scroll = (i == scroll_index);
    vase.scroll_type = (i == scroll_index) ? scroll_object : noone;
}
