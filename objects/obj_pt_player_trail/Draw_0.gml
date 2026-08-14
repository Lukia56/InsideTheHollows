image_alpha -= 0.02;

shader_set(sh_simple);
	shader_set_uniform_f(u_col, 1, 0, 1, image_alpha);
	draw_self();
shader_reset();