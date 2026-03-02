image_alpha += .0005
frames ++

if (frames = 2 * 60){
	instance_create_layer(x, y, layer, obj_caixa, {
	texto1 : "Ah meu filho, esta muito cedo pra nos vermos novamente"
	})
	instance_create_depth(x, y, layer, obj_avo)
}

if (frames = 10 * 60){
	obj_caixa.indice = 0
	obj_caixa.texto1 = "Nao se preocupe, ainda teremos muito tempo, mas agora, voce precisa voltar"		
}

	if (frames > 20 * 60) room_goto(r_fase_3)


