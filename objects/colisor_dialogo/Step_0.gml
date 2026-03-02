alvo = obj_player_topView
if (place_meeting(x, y, alvo)) && (keyboard_check_pressed(vk_enter)) && (!place_meeting(x, y, obj_glitch_quarto)) && (!instance_exists(obj_caixa)){
	instance_create_layer(x, y, "Dialogo", obj_caixa, {
	texto1 : texto,
	resposta : _resposta,
	Lugar : Lugar
})
	if (jaFoi == false){
		global.quarto ++
		jaFoi = true
	}
}



if (frames > 0) && (frames < 60) {nu = 0}else{nu = 5}
//if (frames > 60) && (frames < 120) nu = 0
if (frames > 120) frames = 0

frames ++

show_debug_message(nu)