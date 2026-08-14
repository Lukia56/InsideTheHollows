var _blur_steps			= 6.25;
var _sigma				= 0.2;
var _bloom_threshold	= 0.35;
var _bloom_range		= 0.1;
var _bloom_intensity	= 1;
var _bloom_darken		= 1;
var _bloom_saturation	= 1;

// DRAW:
//-----------------------------------------------------------------------------
if (!surface_exists(ping_surf)){
	ping_surf = surface_create(app_w, app_h);
	bloom_texture = surface_get_texture(ping_surf);
}
if (!surface_exists(pong_surf)){
	pong_surf = surface_create(app_w, app_h);
}

// 1st pass: Draw brights to bloom surface:
// AppSrf -> srf_ping
shader_set(sh_bloom_filter_luminance);
	shader_set_uniform_f(u_bloom_threshold,		_bloom_threshold);
	shader_set_uniform_f(u_bloom_range,			_bloom_range);
	
	surface_set_target(ping_surf);
		draw_surface(application_surface, 0, 0);
	surface_reset_target();
	
// 2nd pass: blur horizontally
// srf_ping -> srf_pong
gpu_set_tex_filter(true);
shader_set(sh_blur_2_pass_gauss_lerp);
	shader_set_uniform_f(u_blur_steps,		_blur_steps);
	shader_set_uniform_f(u_sigma,			_sigma);
	shader_set_uniform_f(u_blur_vector,		1, 0);
	shader_set_uniform_f(u_texel_size,		texel_w, texel_h);
	
	surface_set_target(pong_surf);
		draw_surface(ping_surf, 0, 0);
	surface_reset_target();

// 3nd pass: blur vertically
// srf_pong -> srf_ping
	shader_set_uniform_f(u_blur_vector,		0, 1);
	
	surface_set_target(ping_surf);
		draw_surface(pong_surf, 0, 0);
	surface_reset_target();

gpu_set_tex_filter(false);

// 4th pass: Blend bloom surface with app surface
// Appsrf & srf_ping -> screen
shader_set(sh_bloom_blend);
	shader_set_uniform_f(u_bloom_intensity,		_bloom_intensity);
	shader_set_uniform_f(u_bloom_darken,		_bloom_darken);
	shader_set_uniform_f(u_bloom_saturation,	_bloom_saturation);
	texture_set_stage(u_bloom_texture, bloom_texture);
	//gpu_set_tex_filter_ext(u_bloom_texture, true);
	
	draw_surface_stretched(application_surface, 0, 0, gui_w, gui_h);
shader_reset();