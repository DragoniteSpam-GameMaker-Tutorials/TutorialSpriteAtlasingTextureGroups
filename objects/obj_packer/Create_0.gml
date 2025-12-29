/*var sprite_info = {
    sprites: {
        spr_duck: {
            width: 32,
            height: 32,
            frames: [
                {
                    x: 0,
                    y: 0
                },
                {
                    x: 32,
                    y: 0
                },
                {
                    x: 64,
                    y: 0
                }
            ]
        }
    }
};
*/
var buffer = buffer_load("atlas_info.json");
var json_text = buffer_read(buffer, buffer_string);
var sprite_info = json_parse(json_text);
buffer_delete(buffer);

texturegroup_add("TG_Atlas", "atlas.png", sprite_info);
texturegroup_load("TG_Atlas");