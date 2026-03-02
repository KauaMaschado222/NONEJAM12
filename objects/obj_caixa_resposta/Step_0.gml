
 alvo = obj_player_topView
 if (instance_exists(alvo)){
	alvo.move = false 
 }
if (keyboard_check_pressed(vk_enter)){
	if (selecao == 2){
		alvo.move = true
	with (obj_caixa) instance_destroy();
	instance_destroy()
	}else{
		if (selecao == 1){
			room_goto(Lugar)
		}
	}
	audio_play_sound(snd_click1, 1, 0)
 }
 
var _texto1 = (string_copy(texto1, 0, indice))
var c = string_char_at(_texto1, indice);
 


 
 if (c != "." && c != "?" && c != "," && c != "!"){
	 frames += .3
 }else{
	frames += .03
 }

if (frames >= 1) && (string_length(texto1) > indice){
	indice ++
	audio_play_sound(snd_papyrus, 1, false)
	frames = 0
}

if (keyboard_check_pressed(ord("S"))){
	selecao --
	audio_play_sound(snd_click2, 1, 0)
}

if (keyboard_check_pressed(ord("W"))){
	selecao ++
	audio_play_sound(snd_click2, 1, 0)
}

if (selecao > 2) selecao = 1
if (selecao < 1) selecao = 2


 

	
