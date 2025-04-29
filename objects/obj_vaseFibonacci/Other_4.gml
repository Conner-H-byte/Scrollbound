var scroll_index = irandom(num_vases - 2); // Random vase gets the scroll

for (var i = 0; i < num_vases; i++) {
    var vx = irandom_range(area_x1, area_x2);
    var vy = irandom_range(area_y1, area_y2);

    var vase = instance_create_layer(vx, vy, "Instances", obj_vase);

    // Assign scroll to one vase only
    if (i == scroll_index) {
        vase.contains_scroll = true;
        vase.scroll_type = scroll_object; // Pass the scroll object type
    } else {
        vase.contains_scroll = false;
        vase.scroll_type = noone;
    }
}
