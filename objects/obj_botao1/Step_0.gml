
	if (global.botaoSelecionado == 1) && (keyboard_check_pressed(vk_enter)) && (frames > 35){
		global.selecionado = true
		frames = 0
		global.ataques += 1
	}
	
		if (global.botaoSelecionado == 1) && (keyboard_check_pressed(vk_enter)) && (frames > 35) && (global.ataques = 1){
			obj_coma_dialogo.texto1 = "Desculpa, voce esta deficultando as coisas"
	}
	
	if (frames = 0) instance_create_layer(22, 408, layer, obj_texto_batalha, {
		texto : "Usou \"Lutar\""
	})
	if (global.selecionado){
	image_yscale = lerp(image_yscale, 0, .3);
	image_xscale = lerp(image_xscale, 1, .1);

	if (image_yscale < 0.01)
	{
	    image_yscale = 0;
	}
	}

	if (frames = 5) && (global.selecionado){
		instance_create_layer(x, y, layer, obj_atk)
		instance_destroy()
	}

	frames++

	//show_debug_message(selecionado)

