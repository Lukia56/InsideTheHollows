draw_self();

gpu_set_blendmode(bm_add);
	//mask
	shader_set(sh_simple);
		var _u_col = shader_get_uniform(sh_simple, "col");
		shader_set_uniform_f(_u_col, 1.0, 1.0, 1.0, white);
		draw_self();
	shader_reset();

	//highlight
	draw_sprite_ext(spr_crystal_highlight, highlight_subimg, x, y, 1, 1, 0, c_white, 0.5);
gpu_set_blendmode(bm_normal)