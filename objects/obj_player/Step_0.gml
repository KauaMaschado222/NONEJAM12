
if (vivo){
var right	 = keyboard_check(ord("D"))
var left	 = keyboard_check(ord("A"))
var up		 = keyboard_check(ord("W"))
var down	 = keyboard_check(ord("S"))
var cima	 = keyboard_check_pressed(vk_space)
var dash	 = keyboard_check_pressed(ord("P"))
var agarrar	 = keyboard_check(ord("O"))

if (!move){
	right = 0
	left = 0
	cima = 0
	up = 0
	down = 0
	dash = 0
	agarrar = 0
}

#region Estados
if (!prender){
	if (left) image_xscale = -1
	if (right) image_xscale = 1
}

olhando = image_xscale

if (!place_meeting(x, y + 4, obj_colisor)) no_chao ++
if (place_meeting(x, y + 4, obj_colisor)) no_chao = 0

var na_parede = (place_meeting(x + image_xscale, y, obj_colisor))

if (hspd != 0) && (place_meeting(x, y+1, obj_colisor)) estado = "run"

if (hspd == 0) && (vspd == 0) estado = "idle"

var chao = (place_meeting(x, y + 1, obj_colisor))

//if (instance_exists(obj_cutscene1)){
	if (!move) && (cutscene) && (hspd != 0) estado = "andando"
//}

if (pulando) estado = "pulando"
#endregion

#region Animações
if (estado == "andando") sprite_index = spr_player_andando 
if (estado == "idle") sprite_index = spr_player_idle
if (estado == "run") sprite_index = spr_player_run
if (estado == "agarrando"){
	if (down - up = 0){
		image_speed = 0
	}else{
		image_speed = 1
	}
	sprite_index = spr_player_agarrando
}
if (estado == "deslizando"){
	sprite_index = spr_player_agarrando
	image_speed = 0
}
if (pulando) sprite_index = spr_player_pulando
#endregion

#region Aplicando Movimentos
//if (!in_dash){

	var _hspd = (right - left) * spd;
	vspd += grv
	if (vspd > 6) vspd = 6
	
	if (chao){
		hspd = _hspd
	}else{
		hspd = lerp(hspd, _hspd, .3)
	}

//}	
var caindo = vspd >= 0.3
#endregion

#region escalada
/*
if (place_meeting(x + -1, y, obj_colisor)) && (keyboard_check(ord("O"))){
	estado = "esq_agarrar"
	image_xscale = -1
}

if (place_meeting(x + 1, y, obj_colisor)) && (keyboard_check(ord("O"))){
	estado = "dir_agarrar"
	image_xscale = 1
}

if (estado = "esq_agarrar") or (estado = "dir_agarrar"){
	prender = true;
}else{
	prender = false;
}

if (estado = "esq_agarrar"){
	vspd = (down - up) * 1.3
	hspd = 0
}
	
if (estado = "dir_agarrar"){
	vspd = (down - up) * 1.3
	hspd = 0
}
*/
#endregion

#region Pulo
if (no_chao < 6){
	if (cima){
		vspd = 0
		vspd += jump
		pulando = true
	}
}

	if (vspd >= 0) pulando = false
#endregion

#region Wall Jump

var parede_dir = (place_meeting(x + 1, y, obj_colisor))
var parede_esq = (place_meeting(x - 1, y, obj_colisor))

if (WallTime > 0) WallTime --

if (parede_dir or parede_esq) WallTime = WallMax


if (parede_dir or parede_esq or (WallTime > 0)) && (!pulando) && (no_chao > 4){	
	if (WallTime = WallMax){
		vspd = .6
	}
	sprite_index = spr_player_agarrando_atras
	if (cima){
		WallTime = 0
		sprite_index = spr_player_pulando
		vspd = -6
		hspd += (10 * (parede_dir - parede_esq)) * -1
		if (!parede_dir && !parede_esq){
			hspd += 10 * (right - left)
			vspd = -6.5
		}else{
			image_xscale = -image_xscale
		}
	}
}

if (keyboard_check_released(vk_space)) && (pulando) && (!caindo){
	vspd = .5
	pulando = false

}

#endregion

#region Dash
if (dashs >= 1){
	if (dash){
		in_dash = true
		dash_time = 0
		dashs -= 1
		audio_play_sound(snd_dash, 1, 0)
	}
}
if (in_dash){
	dash_time ++;
	if (dash_time > 3){
		hspd = (right - left) * dash_force;
		vspd = (down - up) * dash_force;
		if (vspd = 0) && (hspd = 0){
			hspd = dash_force * olhando
		}
		instance_create_layer(x, y, layer, obj_player_dash)
	}else{
		vspd = 0
		hspd = 0
	}
}
if (dash_time > 8){
	in_dash = false;
	dash_time = 0;
	hspd = 0
	vspd = 0
}
if (place_meeting(x, y + 1, obj_colisor)) dashs = max_dash


#endregion

#region Colisão Vertical
if (place_meeting(x, y + vspd, obj_colisor)){
	while (!place_meeting(x, y + sign(vspd), obj_colisor)){
		y += sign(vspd)
	}
	vspd = 0
	//if (in_dash) in_dash = false
}
#endregion

#region Colisão Horizontal

	if (place_meeting(x + hspd, y, obj_colisor)){
		while (!place_meeting(x + sign(hspd), y, obj_colisor)){
			x += sign(hspd)
		}
		hspd = 0
		//if (in_dash) in_dash = false
	}

#endregion

if (place_meeting(x, y, obj_colisor)) y -= .3

}

if (place_meeting(x + hspd, y + vspd, obj_colisor))
{
    hspd = 0;
    vspd = 0;
	dash_time = 9
}

#region Morte
if (place_meeting(x, y, obj_espinhos)) && (image_alpha != 0){
	vivo = false
	animacao_morte = true
	reviver = 0
}

if (!vivo){
	morri = true
	image_alpha = 0
	reviver ++
	in_dash = false
}

if (vivo) && (morri){
	audio_play_sound(snd_reviver, 1, 0)
	morri = false
}


if (animacao_morte){
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	instance_create_layer(x, y, layer, obj_explosion)
	audio_play_sound(snd_explosion, 1, 0)
	animacao_morte = false
}


#endregion


x += hspd;
y += vspd;

if (keyboard_check_pressed(ord("O"))){
	move = (!move)
}