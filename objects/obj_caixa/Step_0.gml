 var respostaExiste = false

	 alvo = obj_player_topView
	 if (instance_exists(alvo)){
		alvo.move = false 
	 }
 
	 if (keyboard_check_pressed(vk_enter)) && (string_length(texto1) <= indice) && (instance_exists(alvo)){
		 if (!resposta){
			alvo.move = true
			audio_play_sound(snd_click1, 1, 0)
			instance_destroy()
		 }
	 }
 
	 if (keyboard_check_pressed(vk_enter)) && (string_length(texto1) >= indice){
		 indice = string_length(texto1)
		 audio_play_sound(snd_click1, 1, 0)
	 }
 
	 if (string_length(texto1) = indice) && (keyboard_check_pressed(vk_enter)) && (resposta) && (!respostaExiste){
		instance_create_layer(x + sprite_get_width(spr_caixa) + margem, y, layer, obj_caixa_resposta, 
		{
			Lugar : Lugar
		})
		audio_play_sound(snd_click1, 1, 0)
	 }
 
	var _texto1 = (string_copy(texto1, 0, indice))
	var c = string_char_at(_texto1, indice);
 


 
	 if (c != "." && c != "?" && c != "," && c != "!"){
		 //indice += .3
		 frames += .3
	 }else{
		// indice += .03
		frames += .03
	 }

	if (frames >= 1) && (string_length(texto1) > indice){
		indice ++
		audio_play_sound(snd_papyrus, 1, false)
		frames = 0
	}


 
	 if instance_exists(obj_caixa_resposta) respostaExiste = true
 
	 if (respostaExiste) && (!instance_exists(obj_caixa_resposta)) instance_destroy()


