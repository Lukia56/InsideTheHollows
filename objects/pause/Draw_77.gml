if (paused)
{
	gpu_set_blendenable(false);
	if (!surface_exists(pause_surf)) pause_surf = surface_create(res_w, res_h);
	if (!surface_exists(blur_surf)) blur_surf = surface_create(res_w, res_h);
	
	surface_set_target(application_surface);
		shader_set(sh_blur);
			draw_surface(blur_surf, 0, 0);
		shader_reset();
		
		gpu_set_blendenable(true);
		draw_surface(pause_surf, 0, 0);
		
		draw_set_alpha(0.5);
		draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
		draw_set_alpha(1);
	surface_reset_target();
	gpu_set_blendenable(true);
	
	if (key_pressed(KEY.UP))
	{
		choice --;
		event_user(0);
	}
	else
	if (key_pressed(KEY.DOWN))
	{
		choice ++;
		event_user(0);
	}
	if (key_pressed(KEY.CONFIRM))
	{
		switch choice
		{
			case 1:
				bgm_stop();
				room_goto(rm_settings);
			break;
			case 2:
				bgm_stop();
				room_goto(rm_menu);
			break;
			case 3:
				game_end();
			break;
		}
		event_user(1);
	}
	
	if (choice < 0)
	{
		choice = 3;
		event_user(0);
	}
	if (choice > 3)
	{
		choice = 0;
		event_user(0);
	}
}

if (keyboard_check_pressed(vk_escape) && !(room = rm_menu || room = rm_settings))
{
	event_user(1);
}