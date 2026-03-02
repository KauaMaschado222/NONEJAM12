image_alpha = .9

var cam = view_camera[0];

var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
var larg = camera_get_view_width(view_camera[0]) 
var alt = camera_get_view_height(view_camera[0]) 
var camX = cam_x + larg / 2;
var camY = cam_y + alt / 2;

x = camX
y = camY

margem = 10
gpu_set_texfilter(false);

indice = 0
frames = 0

//texto1 = "Teste"

//Estranho... E como se essa pelucia... Fizesse parte de quem eu sou!