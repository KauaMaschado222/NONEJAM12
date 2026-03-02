var _x = global.respawnX
var _y = global.respawnY

if (!voltando){
vspd += grv

if (pulo){
	vspd -= jump
	pulo = false
}

image_angle += 5 * (choose(-1, 1))

x += hspd
y += vspd
}


timer ++

if (timer > 60){
	x = lerp(x, _x, .2)
	y = lerp(y, _y, .2)
	voltando = true
	image_angle += 50
}

//(point_distance(x, y, _x, _y) > 1) && (timer > 60 * 1.3)

	if (x - global.respawnX < 1) && (y - global.respawnY < 1) && (timer > 60){
		x = global.respawnX
		y = global.respawnY
		obj_player.x = x
		obj_player.y = y
		instance_create_layer(x, y, layer, obj_player_reviver)
		obj_player.vivo = true
		obj_player.image_alpha = 1
		obj_player.sprite_index = spr_player_pulando
		obj_player.vspd = 0
		obj_player.hspd = 0
		obj_player.vspd += -3
		obj_player.dashs = obj_player.max_dash
		instance_destroy()
	}

	
