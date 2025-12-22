function pack_sprites_v2(sprites) {
    var largest_w = 0;
    var largest_h = 0;
    
    var sprite_count = array_length(sprites);
    
    for (var i = 0; i < sprite_count; i++) {
        var sprite = sprites[i];
        largest_w = max(largest_w, sprite_get_width(sprite));
        largest_h = max(largest_h, sprite_get_height(sprite));
    }
    
    var atlas_area = largest_w * largest_h * sprite_count;
    var atlas_side_length = sqrt(atlas_area);
    
    var atlas_width = ceil(atlas_side_length / largest_w) * largest_w;
    var atlas_columns = atlas_width / largest_w;
    var atlas_rows = ceil(sprite_count / atlas_columns);
    var atlas_height = atlas_rows * largest_h;
    
    var atlas = surface_create(atlas_width, atlas_height);
    var atlas_metadata = array_create(sprite_count);
    
    surface_set_target(atlas);
    draw_clear_alpha(c_black, 0);
    
    for (var i = 0; i < sprite_count; i++) {
        var sprite = sprites[i];
        
        var this_column = i mod atlas_columns;
        var this_row = i div atlas_columns;
        
        var this_x = this_column * largest_w;
        var this_y = this_row * largest_h;
        
        draw_sprite(sprite, 0, this_x, this_y);
        
        atlas_metadata[i] = {
            the_sprite: sprite,
            x: this_x,
            y: this_y,
            w: largest_w,
            h: largest_h
        };
    }
    
    surface_reset_target();
    
    var sprite = sprite_create_from_surface(atlas, 0, 0, atlas_width, atlas_height, false, false, 0, 0);
    surface_free(atlas);
    
    return {
        metadata: atlas_metadata,
        atlas: sprite
    }
}