 var _texto1 = (string_copy(texto1, 0, indice))
 var _texto2 = (string_copy(texto2, 0, indice))
 
draw_self()
draw_set_font(fnt_determinacao)

if (selecao == 1){
	draw_set_colour(c_yellow)
}else{
	draw_set_colour(c_white)
}
draw_text_ext(x + margem, y - 5 + margem, _texto1, margem , sprite_get_width(spr_caixa) - margem * 2)

if (selecao == 2){
	draw_set_colour(c_yellow)
}else{
	draw_set_colour(c_white)
}
draw_text_ext(x + margem, y - 5 + margem * 2, _texto2, margem , sprite_get_width(spr_caixa) - margem * 2)