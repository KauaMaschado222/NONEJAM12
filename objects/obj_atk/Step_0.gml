if (contar){
	time ++
}

if (time = 1) instance_create_layer(22, 408, layer, obj_texto_batalha, {
	texto : "Mas Falhou"
})


if (time > 50){
	instance_create_layer(22, 408, layer, obj_texto_batalha, {
	texto : "Ele se aproxima"
	})
	global.vezes += 1
	instance_destroy()
}

miss ++



	if (miss = 5) instance_create_layer(obj_coma.x, obj_coma.y, layer, obj_miss)
