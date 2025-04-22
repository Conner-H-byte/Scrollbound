draw_set_alpha(1);
draw_text(831, 195, "Use arrow keys to move!");
draw_text(1340,544, "Use the x key to attack");
draw_text(1340,100, "Defeat minibosses for keys");
draw_text(1340,150, "to progress to the next level");
// Draw the boxes and arrows 200 pixels higher

// Draw the boxes and arrows 200 pixels higher

// Box size and position
var box_width = 50;
var box_height = 50;
var box_x = 934;
var box_y = 450 - 200;  // Move everything 200 pixels higher

// Draw the box (for up arrow)
draw_set_color(c_black);  // Box color
draw_rectangle(box_x - box_width / 2, box_y - box_height / 2, box_x + box_width / 2, box_y + box_height / 2, false);

// Draw the up arrow
draw_set_color(c_gray); // Arrow color
draw_triangle(box_x, box_y - box_height / 4, box_x - box_width / 4, box_y + box_height / 4, box_x + box_width / 4, box_y + box_height / 4, false);

// Update position for next arrow
box_y += 50;

// Draw the box (for down arrow)
draw_set_color(c_black);  // Box color
draw_rectangle(box_x - box_width / 2, box_y - box_height / 2, box_x + box_width / 2, box_y + box_height / 2, false);

// Draw the down arrow
draw_set_color(c_gray); // Arrow color
draw_triangle(box_x, box_y + box_height / 4, box_x - box_width / 4, box_y - box_height / 4, box_x + box_width / 4, box_y - box_height / 4, false);

// Update position for next arrow
box_y += 10;

// Draw the box (for left arrow) - Move it to the left
var left_box_x = box_x + 50;  // Move left box 50 pixels to the right
var left_box_y = box_y - 30;  // Move the box 50 pixels higher
draw_set_color(c_black);  // Box color
draw_rectangle(left_box_x - box_width / 2, left_box_y - box_height / 2, left_box_x + box_width / 2, left_box_y + box_height / 2, false);

// Draw the left arrow
draw_set_color(c_gray); // Arrow color
draw_triangle(left_box_x, left_box_y, left_box_x - box_width / 4, left_box_y - box_height / 4, left_box_x - box_width / 4, left_box_y + box_height / 4, false);

// Update position for next arrow
box_y += 50;

// Draw the box (for right arrow) - Move it 100 pixels to the right and 50 pixels up
var right_box_x = box_x - 50;  // Move right box 100 pixels to the right
var right_box_y = box_y - 80;  // Move right box 50 pixels up
draw_set_color(c_black);  // Box color
draw_rectangle(right_box_x - box_width / 2, right_box_y - box_height / 2, right_box_x + box_width / 2, right_box_y + box_height / 2, false);

// Draw the right arrow
draw_set_color(c_gray); // Arrow color
draw_triangle(right_box_x, right_box_y, right_box_x + box_width / 4, right_box_y - box_height / 4, right_box_x + box_width / 4, right_box_y + box_height / 4, false);

if (obj_tutorial_vase.broken && obj_tutorial_vase_dash.broken && obj_tutorial_vase_Fireball.broken && obj_tutorial_vase_Lightning.broken && obj_tutorial_vase_IceBlast.broken){
	draw_set_color(c_white);
	draw_text(710, 926, "While vases contain scrolls, not every vase has one. Search Carfully!");
	draw_text(710,976,"Activate the ability using the corresponding number on the keyboard. There is a cool down!");
}