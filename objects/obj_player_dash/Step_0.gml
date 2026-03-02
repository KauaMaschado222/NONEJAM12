sprite_index = obj_player.sprite_index
image_xscale = obj_player.image_xscale


image_alpha -= .1
if (image_alpha < 0) instance_destroy()