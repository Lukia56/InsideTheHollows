paused = !paused;
choice = 0;
if (paused)
{
	gpu_set_blendenable(false);
	
	instance_deactivate_all(true);
	instance_activate_object(game);
	
	txt_pause = text_writing(290, 50, 0, "pause.title");
	txt_continue = text_writing(280, 150, 0, "pause.continue");
	txt_continue.overwrite_color_enable = true;
	txt_settings = text_writing(280, 180, 0, "pause.settings");
	txt_settings.overwrite_color_enable = true;
	txt_menu = text_writing(280, 210, 0, "pause.menu");
	txt_menu.overwrite_color_enable = true;
	txt_quit = text_writing(280, 240, 0, "pause.quit");
	txt_quit.overwrite_color_enable = true;
	event_user(0);
	
	pause_surf = surface_create(res_w, res_h);
	blur_surf = surface_create(res_w, res_h);
	surface_set_target(pause_surf);
		draw_surface(application_surface, 0, 0);
	surface_reset_target();
	surface_set_target(blur_surf);
		draw_surface(pause_surf, 0, 0);
	surface_reset_target();
	
	game.ef_lpf_to = 100;
	
	gpu_set_blendenable(true);
}
else
{
	instance_activate_all();
	
	instance_destroy(txt_pause);
	instance_destroy(txt_continue);
	instance_destroy(txt_settings);
	instance_destroy(txt_menu);
	instance_destroy(txt_quit);
	
	surface_free(pause_surf);
	pause_surf = -1;
	surface_free(blur_surf);
	blur_surf = -1;
	
	game.ef_lpf_to = 20000;
}