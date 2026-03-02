if (instance_exists(obj_player)){
	alvo = obj_player;
}

if (alvo.vivo = true){
	x = lerp(x, alvo.x, .3)
	y = lerp(y, alvo.y, .3)
	var larg_camera = camera_get_view_width(view_camera[0])
	var alt_camera = camera_get_view_height(view_camera[0])
	var camX = (x - larg_camera / 2)
	var camY = (y - alt_camera / 2)
	camX = clamp(camX, 0, room_width - larg_camera)
	camY = clamp(camY, 0, room_height - alt_camera)

	camera_set_view_pos(view_camera[0], camX, camY)
}

if (!alvo.vivo) && (obj_explosion.timer > 30){
	x = lerp(x, global.respawnX, .05)
	y = lerp(y, global.respawnY, .05)
	var larg_camera = camera_get_view_width(view_camera[0])
	var alt_camera = camera_get_view_height(view_camera[0])
	var camX = (x - larg_camera / 2)
	var camY = (y - alt_camera / 2)
	camX = clamp(camX, 0, room_width - larg_camera)
	camY = clamp(camY, 0, room_height - alt_camera)

	camera_set_view_pos(view_camera[0], camX, camY)
}

if (!alvo.vivo) && (obj_explosion.timer < 10){
	
	randomise()
	var lateral = random_range(-10, 10) * 10
	randomise()
	var vertical = random_range(-10, 10) * 10
	x = lerp(x, x + lateral, .05)
	y = lerp(y, y + vertical, .05)
	var larg_camera = camera_get_view_width(view_camera[0])
	var alt_camera = camera_get_view_height(view_camera[0])
	var camX = (x - larg_camera / 2)
	var camY = (y - alt_camera / 2)
	camX = clamp(camX, 0, room_width - larg_camera)
	camY = clamp(camY, 0, room_height - alt_camera)

	camera_set_view_pos(view_camera[0], camX, camY)
}