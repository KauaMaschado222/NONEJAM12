if (!global.selecionado){
	if (global.botaoSelecionado == 1){
		draw_sprite_ext(spr_botoes_1, 0, x, y, 1.1, 1, 0, c_yellow, 1)
	}else{
		draw_sprite_ext(spr_botoes_1, 0, x, y, 1, 1, 0, c_white, 1)
	}
}else{
	draw_self()
}