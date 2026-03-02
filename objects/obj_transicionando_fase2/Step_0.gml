image_alpha += .0005
frames ++

if (frames = 2 * 60){
	instance_create_layer(x, y, layer, obj_caixa, {
	texto1 : "emu smvoer i,lofh emnevntoa Ah arp oumti ons tase deco "
	})
	instance_create_depth(x, y, layer, obj_avo_estranho)
}

if (frames = 10 * 60){
	obj_caixa.indice = 0
	obj_caixa.texto1 = "laovrt es Nao mtiou niada smreoet sma ga,roa o,etpm er,opceup acipres eovc "		
}

if (frames > 18 * 60) transicao = true

if (r_transicao_2){
	if (frames > 20 * 60) room_goto(r_corredor)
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
