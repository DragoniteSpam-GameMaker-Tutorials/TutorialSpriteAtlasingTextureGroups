function pack_sprites_v1(sprites) {
    var w = 0;
    var h = 0;
    
    for (var i = 0; i < array_length(sprites); i++) {
        var sprite = sprites[i];
        w += sprite_get_width(sprite);
        h = max(h, sprite_get_height(sprite));
    }
    
    var surface = surface_create(w, h);
    
    surface_set_target(surface);
    draw_clear_alpha(c_black, 0);
    
    var xx = 0;
    var yy = 0;
    
    for (var i = 0; i < array_length(sprites); i++) {
        var sprite = sprites[i];
        draw_sprite(sprite, 0, xx, yy);
        xx += sprite_get_width(sprite);
    }
    
    surface_reset_target();
    
    var final_atlas = sprite_create_from_surface(surface, 0, 0, w, h, false, false, 0, 0);
    surface_free(surface);
    
    return final_atlas;
}