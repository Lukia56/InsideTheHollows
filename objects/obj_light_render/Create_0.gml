flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.SHADER, false);
active = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.SHADER);

u_pos = shader_get_uniform(sh_light, "u_pos");
u_zz = shader_get_uniform(sh_light, "zz");
u_str = shader_get_uniform(sh_light, "u_str");
u_pos2 = shader_get_uniform(sh_shadow, "u_pos");

vertex_format_begin();
vertex_format_add_position_3d();
vf = vertex_format_end();
vb = vertex_create_buffer();

shad_surf = -1;

app_w = display_get_width();
app_h = display_get_height();

function bg_begin()
{
	gpu_set_colorwriteenable(1, 1, 1, 0);
}
function bg_end()
{
	gpu_set_colorwriteenable(1, 1, 1, 1);
}

var _bg0 = layer_get_id("Background");
var _bg1 = layer_get_id("Background_0");

layer_script_begin(_bg0, bg_begin);
layer_script_end(_bg1, bg_end);