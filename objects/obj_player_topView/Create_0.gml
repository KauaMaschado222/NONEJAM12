spd = 2
hspd = 0
vspd = 0
estado = "noone"
move = true

var cam = view_camera[0];

var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
var larg = camera_get_view_width(view_camera[0]) 
var alt = camera_get_view_height(view_camera[0]) 
var camX = cam_x + larg / 2;
var camY = cam_y + alt / 2;

layer_sequence_create("Sequences", camX, camY, s_abrindo)