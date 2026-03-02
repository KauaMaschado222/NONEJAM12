if (move){
var right	 = keyboard_check(ord("D"))
var left	 = keyboard_check(ord("A"))
var up		 = keyboard_check(ord("W"))
var down	 = keyboard_check(ord("S"))

hspd = (right - left) * spd
vspd = (down - up) * spd

#region Estados
if (up) estado = "cima"
if (down) estado = "baixo"
if (right) estado = "direita"
if (left) estado = "esquerda"
if (hspd = 0 && vspd = 0) estado = "idle"
#endregion

#region Animações
if (estado = "direita"){
	sprite_index = spr_player_lado
	image_xscale = 1
}
if (estado = "esquerda"){
	sprite_index = spr_player_lado 
	image_xscale = -1
}
if (estado = "cima"){
	sprite_index = spr_player_costas
	image_xscale = -1
}
if (estado = "baixo"){
	sprite_index = spr_player_frente
	image_xscale = 1
}

if (estado = "idle") && (sprite_index = spr_player_lado){
	sprite_index = spr_player_lado_idle
}
if (estado = "idle") && (sprite_index = spr_player_costas){
	sprite_index = spr_player_costas_idle
}
if (estado = "idle") && (sprite_index = spr_player_frente){
	sprite_index = spr_player_frente_idle
}

#endregion

#region Colisão Vertical
if (place_meeting(x, y + vspd, obj_colisor)){
	while (!place_meeting(x, y + sign(vspd), obj_colisor)){
		y += sign(vspd)
	}
	vspd = 0
}
#endregion

#region Colisão Horizontal

	if (place_meeting(x + hspd, y, obj_colisor)){
		while (!place_meeting(x + sign(hspd), y, obj_colisor)){
			x += sign(hspd)
		}
		hspd = 0
	}

#endregion


show_debug_message(image_angle)

x += hspd
y += vspd
}