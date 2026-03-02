

if (place_meeting(x, y, obj_player_topView)) && (!instance_exists(obj_caixa))  && (!instance_exists(obj_coma_player)){
	draw_sprite(spr_enter, 1, obj_player_topView.x, obj_player_topView.y - 15 + nu)
}
