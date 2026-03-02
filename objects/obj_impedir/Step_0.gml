time ++

if (time > 50){
	instance_create_layer(22, 408, layer, obj_texto_batalha, {
	texto : "Ele se aproxima"
	})
	global.vezes += 1
	instance_destroy()
}