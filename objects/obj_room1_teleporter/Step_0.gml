alvo = obj_player

if (place_meeting(x, y, alvo)) && (!rodei){
	alvo.move = false
	transicao = true
	rodei = true
}

if (transicao){
var cam = view_camera[0];

var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
var larg = camera_get_view_width(view_camera[0]) 
var alt = camera_get_view_height(view_camera[0]) 
var camX = cam_x + larg / 2;
var camY = cam_y + alt / 2;

layer_sequence_create("Sequences", camX, camY, s_fechando)
transicao = false
}

if (rodei) frames ++

if (frames > 90) room_goto(r_fase_1)
