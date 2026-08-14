siner ++;
time ++;

if (time > 120)
{
	alarm[1] = 1;
	time = 0;
}

if (active)
{
	draw_sprite(spr_air_jump_gem, subimg, x, y + dsin(siner * 2));
	draw_sprite(spr_air_jump_highlight, highlight_subimg, x, y + dsin(siner * 2));
}
else draw_sprite(spr_air_jump_empty, 0, x, y);

shader_set(sh_simple);
	var _u_col = shader_get_uniform(sh_simple, "col");
	shader_set_uniform_f(_u_col, 1.0, 1.0, 1.0, white);
	draw_sprite(spr_air_jump_gem, 0, x, y + dsin(siner * 2));
shader_reset();