alvo = obj_player
if (place_meeting(x, y, alvo)) && (!cutscene) && (alvo.vivo){
	cutscene = true
	alvo.cutscene = true
	audio = true
}

var caveiraDist = point_distance(alvo.x, alvo.y, obj_caveira.x, obj_caveira.y)

if (cutscene){
	
	if(audio){
		var snd = audio_play_sound(snd_terremoto, 0, 0)
		audio_sound_gain(snd, 0, 0);
		audio_sound_gain(snd, 1, 20000);
		audio = false
	}
	
	frames ++
	alvo.move = false
	
	
	if (frames > 0) && (frames < 60){
		andando = false;
	}
	
	if (frames > 60) && (frames < 60 * 2){
		andando = false;
	}
	
	if (frames > 60 * 2) && (frames < 60 * 4){
		andando = true;
	}
	
	if (frames > 60 * 3) && (frames < 60 * 6){
		andando = false;
	}
	
	if (frames > 60 * 6) && (frames < 60 * 10){
		andando = true;
		vel = -1
	}
	
	if (frames > 60 * 10) && (frames < 60 * 12){
		andando = false;
	}
	
	if (frames > 60 * 12) && (caveiraDist > 25){
		andando = true;
		vel = -.5
		//camera -= .01
	}
	
	if (caveiraDist < 25){
		andando = false;
		alvo.image_alpha = 0
		if (!instance_exists(obj_player_pegando)) instance_create_layer(alvo.x, alvo.y, layer, obj_player_pegando,{ fase : 3})
		//camera -= .01

	}
		camera -= .0005
		var camH = camera_get_view_height(view_camera[0])
		var camW = camera_get_view_width(view_camera[0])
		camW_ = lerp(camW, 128, .002)
		camH_ = lerp(camH, 72, .002)
		camera_set_view_size(view_camera[0], camW_, camH_)
	
	forcaW = camera * choose(1, -1)
	forcaH = camera * choose(1, -1)
	obj_camera.x = alvo.x
	obj_camera.y = alvo.y
	obj_camera.x += forcaW
	obj_camera.y += forcaH

	
	if (andando){
		alvo.hspd = 1
		alvo.x += vel
	}else if (!andando){
		alvo.hspd = 0
		alvo.x += 0
	}
}



