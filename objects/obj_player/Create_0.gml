spd = 3.5
hspd =0
vspd = 0
grv = .4
jump = -6
pulando = false
no_chao = 0
estado = "idle"
dash_force = 12
dash_time = 0
in_dash = false
max_dash = 2
dashs = max_dash
pulo_parede = false
pulo_parede_time = 0
olhando = 1
prender = false
vivo = true
animacao_morte = false
reviver = 0
WallMax = 10
WallTime = 0
move = true
morri = false
cutscene = false
//Transicao

var cam = view_camera[0];

var cam_x = camera_get_view_x(cam);
var cam_y = camera_get_view_y(cam);
var larg = camera_get_view_width(view_camera[0]) 
var alt = camera_get_view_height(view_camera[0]) 
var camX = cam_x + larg / 2;
var camY = cam_y + alt / 2;

layer_sequence_create("Sequences", camX, camY, s_abrindo)