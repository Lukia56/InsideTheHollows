application_surface_draw_enable(false);

u_bloom_threshold = shader_get_uniform(sh_bloom_filter_luminance, "bloom_threshold");
u_bloom_range = shader_get_uniform(sh_bloom_filter_luminance, "bloom_range");

u_blur_steps			= shader_get_uniform(sh_blur_2_pass_gauss_lerp, "blur_steps");
u_sigma					= shader_get_uniform(sh_blur_2_pass_gauss_lerp, "sigma");
u_blur_vector			= shader_get_uniform(sh_blur_2_pass_gauss_lerp, "blur_vector");
u_texel_size			= shader_get_uniform(sh_blur_2_pass_gauss_lerp, "texel_size");

u_bloom_intensity		= shader_get_uniform(sh_bloom_blend, "bloom_intensity");
u_bloom_darken			= shader_get_uniform(sh_bloom_blend, "bloom_darken");
u_bloom_saturation		= shader_get_uniform(sh_bloom_blend, "bloom_saturation");
u_bloom_texture			= shader_get_sampler_index(sh_bloom_blend, "bloom_texture");

ping_surf = -1;
pong_surf = -1;

bloom_texture = -1;

gui_w = display_get_gui_width();
gui_h = display_get_gui_height();

app_w = gui_w;
app_h = gui_h;

texel_w	= 1 / app_w;
texel_h	= 1 / app_h;