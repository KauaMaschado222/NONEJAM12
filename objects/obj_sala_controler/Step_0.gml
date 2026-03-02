if (global.quarto = 2) && (cutscene = false){
	cutscene = true
}

if (cutscene){
	frames ++
	alvo = obj_player_topView
	
	alvo.move = false
	
	if (!instance_exists(obj_caixa)) && (!texto){
		frames ++
		if (frames > 10){
			texto = true
			instance_create_layer(x, y, "Dialogo", obj_caixa, {
		texto1 : "Voce nunca mais fara parte desse mundo. Voce pertence ao limbo agora"
})
		}
	}
		if (!instance_exists(obj_caixa)) && (texto){
			alvo.image_alpha = 0
			instance_create_layer(alvo.x, alvo.y, layer, obj_coma_player)
		}
}
	