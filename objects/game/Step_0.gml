if (keyboard_check_pressed(vk_f3) || keyboard_check_pressed(ord("0")))
{
	global.debug_mode = !global.debug_mode;
}
if (global.debug_mode)
{
	if (keyboard_check_pressed(vk_f2) || keyboard_check_pressed(ord("R")))
	{
		game_restart();
	}
	if (keyboard_check_pressed(vk_f4))
	{
		flag_set(FLAG_TYPE.STATIC, FLAG_STATIC.STAGE_COMPLETION, 4);
	}
}
if (keyboard_check_pressed(ord("Q")))
{
	game_end();
}

/*if (key_pressed(KEY.PAUSE))
{
	if !(room = rm_menu || room = rm_settings)
	{
		paused = !paused;
		if (!paused)
		{
			instance_activate_all();
			surface_free(pause_surf);
			pause_surf = -1;
		}
	}
}*/

lpf_step();

audio_master_gain(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.MASTER_VOL));
if (audio_is_playing(global.bgm_id))
	audio_sound_gain(global.bgm_id, global.bgm_vol * flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.BGM_VOL), 0);

if (window_get_fullscreen() != flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.FULLSCREEN))
{
	window_set_fullscreen(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.FULLSCREEN));
}