
	if (global.botaoSelecionado == 3) && (keyboard_check_pressed(vk_enter)) && (frames > 30){
		global.selecionado = true
		time = 0
		frames = 0
	}

	time ++

	if (time = 1) instance_create_layer(22, 408, layer, obj_texto_batalha, {
		texto : "Usou \"Desistir\""
	})

	if (global.selecionado){
	image_yscale = lerp(image_yscale, 0, .3);
	image_xscale = lerp(image_xscale, 1, .1);

	if (image_yscale < 0.01)
	{
	    image_yscale = 0;
	}
	}

	if (frames = 50) && (global.selecionado){
		instance_create_layer(x, y, layer, obj_implorar)
		instance_destroy()
	}

	frames++
