if (active)
{
	if (!surface_exists(shad_surf))
	{
		shad_surf = surface_create(window_get_width(), window_get_height());
	}

	matrix_set(matrix_world, matrix_build(-camera.x, -camera.y, 0, 0, 0, 0, 1, 1, 1));
	surface_set_target(shad_surf);
	var _final_alpha = alpha * flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.BRIGHTNESS) * 255;
	var _col = make_color_rgb(_final_alpha, _final_alpha, _final_alpha);
	draw_clear_alpha(_col, 0);

	with (obj_light)
	{
		gpu_set_blendmode_ext_sepalpha(bm_zero, bm_one, bm_one, bm_zero);
		shader_set(sh_shadow);
		shader_set_uniform_f(other.u_pos2, x, y);
		vertex_submit(other.vb, pr_trianglelist, -1);
	
		gpu_set_blendmode_ext_sepalpha(bm_inv_dest_alpha, bm_one, bm_zero, bm_zero);
		shader_set(sh_light);
		shader_set_uniform_f(other.u_pos, x, y);
		shader_set_uniform_f(other.u_zz, size);
		shader_set_uniform_f(other.u_str, str);
		draw_rectangle_color(camera.x, camera.y, camera.x + 640, camera.y + 360, color, color, color, color, 0);
	}
	shader_reset();

	gpu_set_blendmode_ext(bm_zero, bm_src_alpha);
	draw_surface(application_surface, camera.x, camera.y);
	surface_reset_target();
	matrix_set(matrix_world, matrix_build(0, 0, 0, 0, 0, 0, 1, 1, 1));

	gpu_set_blendmode_ext(bm_dest_color, bm_inv_dest_alpha);
	draw_surface(shad_surf, camera.x, camera.y);

	gpu_set_blendmode(bm_normal);


	/*surface_reset_target();
	matrix_set(matrix_world, matrix_build(0, 0, 0, 0, 0, 0, 1, 1, 1));

	gpu_set_blendmode_ext(bm_zero, bm_src_color);
	shader_set(sh_shadsurf);
	draw_surface_ext(shad_surf, camera.x, camera.y, 1, 1, 0, c_white, alpha);

	shader_reset();
	gpu_set_blendmode(bm_normal);*/
}