image_alpha += .0005
frames ++

if (frames = 2 * 60){
	instance_create_layer(x, y, layer, obj_caixa, {
	texto1 : "Ei, voce tem que sair dessa, voce nao tem ideia de como faz falta rsrsrsrs..."	
	})
	instance_create_depth(x, y, layer, obj_amiga1)
}

if (frames = 10 * 60){
	obj_caixa.indice = 0
	obj_caixa.texto1 = "Por Favor, eu sinto tanta saudade do seu sorriso"	
}

	if (frames > 16 * 60) room_goto(r_fase_2)


