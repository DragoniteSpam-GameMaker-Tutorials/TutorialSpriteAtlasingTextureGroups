var all_sprites = texturegroup_get_sprites("TG_Atlas");

var yy = 32;
for (var i = 0; i < array_length(all_sprites); i++) {
    var sprite = all_sprites[i];
    draw_sprite(sprite, current_second, 32, yy);
    draw_text(32 + sprite_get_width(sprite), yy, sprite_get_name(sprite));
    yy += sprite_get_height(sprite);
}