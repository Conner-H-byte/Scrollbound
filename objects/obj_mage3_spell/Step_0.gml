var tilemap = layer_tilemap_get_id("dungeonWalls"); 

if (tilemap_get_at_pixel(tilemap, x, y) != 0) {
    instance_destroy();
}