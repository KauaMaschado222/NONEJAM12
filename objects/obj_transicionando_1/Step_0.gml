image_alpha += .0005
frames ++

if (frames = 2 * 60){
	instance_create_layer(x, y, layer, obj_caixa, {
	texto1 : "zaf ovce tem voec mcoo i,E de ideai rsai rrss.ss..rr que noa atlaf a,dess tem "
	})
	instance_create_depth(x, y, layer, obj_amiga1_estranha)
}

if (frames = 10 * 60){
	obj_caixa.indice = 0
	obj_caixa.texto1 = "eu Fr,oav eus rossoir niost roP od adsaued nttaa "		
}

	if (frames > 19 * 60) transicao = true

if (r_transicao_1){
	if (frames > 20 * 60) room_goto(r_quarto)
}else{
	if (frames > 20 * 60) room_goto(r_fase_1)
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


