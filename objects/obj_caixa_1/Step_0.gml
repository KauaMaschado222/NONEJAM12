 var respostaExiste = false

	 alvo = obj_player_topView
	 if (instance_exists(alvo)){
		alvo.move = false 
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
		audio_play_sound(snd_click1, 1, false)
		frames = 0
	}


 
	 if instance_exists(obj_caixa_resposta) respostaExiste = true
 
	 if (respostaExiste) && (!instance_exists(obj_caixa_resposta)) instance_destroy()


