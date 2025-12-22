function pack_sprites_v3(sprites) {
    var largest_w = 0;
    var largest_h = 0;
    
    var sprite_count = array_length(sprites);
    var sprite_rects = array_create(sprite_count);
    
    for (var i = 0; i < sprite_count; i++) {
        var sprite = sprites[i];
        largest_w = max(largest_w, sprite_get_width(sprite));
        largest_h = max(largest_h, sprite_get_height(sprite));
        sprite_rects[i] = {
            x: 0,
            y: 0,
            w: sprite_get_width(sprite),
            h: sprite_get_height(sprite),
            placed: false,
            sprite: sprite
        };
    }
    
    array_sort(sprite_rects, function(a, b) {
        return sign(b.h - a.h);
    });
    
    var atlas_width = 1000;
    var atlas_height = 0;
    
    for (var i = 0; i < sprite_count; i++) {
        var this_sprite = sprite_rects[i];
        
        var yy = 0;
        while (true) {
            for (var xx = 0; xx < atlas_width - this_sprite.w; xx++) {
                var overlap = false;
                
                for (var j = 0; j < sprite_count; j++) {
                    var that_sprite = sprite_rects[j];
                    
                    if (that_sprite.placed) {
                        var this_x1 = xx;
                        var this_y1 = yy;
                        var this_x2 = this_x1 + this_sprite.w;
                        var this_y2 = this_y1 + this_sprite.h;
                        
                        var that_x1 = that_sprite.x;
                        var that_y1 = that_sprite.y;
                        var that_x2 = that_x1 + that_sprite.w;
                        var that_y2 = that_y1 + that_sprite.h;
                        
                        if (rectangle_in_rectangle(this_x1, this_y1, this_x2, this_y2, that_x1, that_y1, that_x2, that_y2)) {
                            overlap = true;
                            break;
                        }
                    }
                }
                
                if (!overlap) {
                    this_sprite.x = xx;
                    this_sprite.y = yy;
                    this_sprite.placed = true;
                    atlas_height = max(atlas_height, this_sprite.y + this_sprite.h);
                    break;
                }
            }
            
            if (this_sprite.placed) {
                break;
            }
            
            yy++;
        }
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    var atlas = surface_create(atlas_width, atlas_height);
    
    surface_set_target(atlas);
    draw_clear_alpha(c_black, 0);
    
    for (var i = 0; i < sprite_count; i++) {
        var sprite_info = sprite_rects[i];
        
        draw_sprite(sprite_info.sprite, 0, sprite_info.x, sprite_info.y);
    }
    
    surface_reset_target();
    
    var sprite = sprite_create_from_surface(atlas, 0, 0, atlas_width, atlas_height, false, false, 0, 0);
    surface_free(atlas);
    
    return {
        metadata: sprite_rects,
        atlas: sprite
    }
}