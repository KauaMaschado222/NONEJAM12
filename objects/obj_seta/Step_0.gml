
	if (keyboard_check_pressed(ord("S"))){
		selecao ++
	}
	if (keyboard_check_pressed(ord("W"))){
		selecao --
	}

	if (selecao > 3) selecao = 1
	if (selecao < 1) selecao = 3

	global.botaoSelecionado = selecao

	if (instance_exists(obj_botao1)) && (instance_exists(obj_botao2)) && (instance_exists(obj_botao3)){
	if (global.botaoSelecionado == 1) y = obj_botao1.y
	if (global.botaoSelecionado == 2) y = obj_botao2.y
	if (global.botaoSelecionado == 3) y = obj_botao3.y
	}

	if (keyboard_check_pressed(vk_enter)) && (!indo){
		indo = true
		time = 0
	}
	if (indo) x += 60


	time++
	
	if (time = 60) && (indo){
		indo = false
		x = 594
		global.selecionado = false
		instance_create_layer(x, y, layer, obj_botao1)
		instance_create_layer(x, y, layer, obj_botao2)
		instance_create_layer(x, y, layer, obj_botao3)
	}
