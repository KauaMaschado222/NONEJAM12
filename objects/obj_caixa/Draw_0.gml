 var _texto1 = (string_copy(texto1, 0, indice))
 
 draw_set_color (c_white)
draw_self()
draw_set_font(fnt_determinacao)
draw_text_ext(x + margem, y + margem, _texto1, margem , sprite_get_width(spr_caixa) - margem * 2)