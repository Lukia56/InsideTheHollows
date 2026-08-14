if (screen = 0)
{
	if (key_pressed(KEY.UP))
	{
		if (choice > 1)
		{
			choice -= 2;
			event_user(1);
		}
	}
	if (key_pressed(KEY.DOWN))
	{
		if (choice < 3)
		{
			choice += 2;
			event_user(1);
		}
	}
	if (key_pressed(KEY.RIGHT))
	{
		if (choice mod 2 = 0 && choice != 4)
		{
			choice ++;
			event_user(1);
		}
	}
	if (key_pressed(KEY.LEFT))
	{
		if (choice mod 2 != 0)
		{
			choice --;
			event_user(1);
		}
	}
	if (key_pressed(KEY.CONFIRM))
	{
		switch choice
		{
			case 0:
				choice = 0;
				screen = 1;
				event_user(0);
			break;
			case 1:
				choice = 0;
				screen = 2;
				event_user(0);
			break;
			case 2:
				//choice = 0;
				//screen = 3;
				//event_user(0);
			break;
			case 3:
				choice = 0;
				screen = 4;
				event_user(0);
			break;
			case 4:
				screen = -1;
				trans_start(rm_menu);
				event_user(2);
			break;
		}
	}
}
else
//audio
if (screen = 1)
{
	if (key_pressed(KEY.UP))
	{
		if (choice > 0)
		{
			choice --;
			event_user(1);
		}
	}
	if (key_pressed(KEY.DOWN))
	{
		if (choice < 4)
		{
			choice ++;
			event_user(1);
		}
	}
	
	if (key_held(KEY.RIGHT))
	{
		var _type = FLAG_TYPE.SETTINGS;
		var _vol = 0;
		switch choice
		{
			case 0:
				_vol = flag_get(_type, FLAG_SETTINGS.MASTER_VOL);
				if (_vol < 1)
				{
					flag_set(_type, FLAG_SETTINGS.MASTER_VOL, _vol + 0.01);
					//audio_master_gain(0, _vol);
				}
			break;
			case 1:
				_vol = flag_get(_type, FLAG_SETTINGS.BGM_VOL);
				if (_vol < 1)
				{
					flag_set(_type, FLAG_SETTINGS.BGM_VOL, _vol + 0.01);
				}
			break;
			case 2:
				_vol = flag_get(_type, FLAG_SETTINGS.ENV_VOL);
				if (_vol < 1)
				{
					flag_set(_type, FLAG_SETTINGS.ENV_VOL, _vol + 0.01);
				}
			break;
			case 3:
				_vol = flag_get(_type, FLAG_SETTINGS.SE_VOL);
				if (_vol < 1)
				{
					flag_set(_type, FLAG_SETTINGS.SE_VOL, _vol + 0.01);
				}
			break;
		}
	}
	if (key_held(KEY.LEFT))
	{
		var _type = FLAG_TYPE.SETTINGS;
		var _vol = 0;
		switch choice
		{
			case 0:
				_vol = flag_get(_type, FLAG_SETTINGS.MASTER_VOL);
				if (_vol > 0)
				{
					flag_set(_type, FLAG_SETTINGS.MASTER_VOL, _vol - 0.01);
					audio_set_master_gain(0, _vol);
				}
			break;
			case 1:
				_vol = flag_get(_type, FLAG_SETTINGS.BGM_VOL);
				if (_vol > 0)
				{
					flag_set(_type, FLAG_SETTINGS.BGM_VOL, _vol - 0.01);
					audio_set_master_gain(0, _vol);
				}
			break;
			case 2:
				_vol = flag_get(_type, FLAG_SETTINGS.ENV_VOL);
				if (_vol > 0)
				{
					flag_set(_type, FLAG_SETTINGS.ENV_VOL, _vol - 0.01);
					audio_set_master_gain(0, _vol);
				}
			break;
			case 3:
				_vol = flag_get(_type, FLAG_SETTINGS.SE_VOL);
				if (_vol > 0)
				{
					flag_set(_type, FLAG_SETTINGS.SE_VOL, _vol - 0.01);
					audio_set_master_gain(0, _vol);
				}
			break;
		}
	}
	
	if (key_pressed(KEY.CONFIRM))
	{
		switch choice
		{
			case 0:
				
			break;
			
			case 4:
				choice = 0;
				screen = 0;
				flag_save(FLAG_TYPE.SETTINGS);
				event_user(0);
			break;
		}
	}
}
else
//controls
if (screen = 2)
{
	if (key_pressed(KEY.UP))
	{
		if (choice > 0)
		{
			choice --;
			event_user(1);
		}
	}
	if (key_pressed(KEY.DOWN))
	{
		if (choice < 2)
		{
			choice ++;
			event_user(1);
		}
	}
	if (key_pressed(KEY.CONFIRM))
	{
		switch choice
		{
			case 0:
				choice = 0;
				screen = 20;
				event_user(0);
			break;
			case 1:
				if (gamepad_is_connected(0))
				{
					choice = 0;
					screen = 21;
					event_user(0);
				}
				else
				{
					txt_controller_lost.overwrite_alpha = 1;
				}
			break;
			case 2:
				choice = 1;
				screen = 0;
				event_user(0);
			break;
		}
	}
}
else
	if (screen = 20)
	{
		if (key_pressed(KEY.UP))
		{
			if (choice > 1)
			{
				if (choice <= 7)
				{
					choice -= 2;
					event_user(1);
				}
				else
				{
					choice --;
					event_user(1);
				}
			}
		}
		if (key_pressed(KEY.DOWN))
		{
			if (choice <= 6)
			{
				choice += 2;
				event_user(1);
			}
			else
			if (choice = 7 || choice = 8)
			{
				choice ++;
				event_user(1)
			}
		}
		if (key_pressed(KEY.RIGHT))
		{
			if (choice mod 2 = 0 && choice <= 6)
			{
				choice ++;
				event_user(1);
			}
		}
		if (key_pressed(KEY.LEFT))
		{
			if (choice mod 2 != 0 && choice <= 7)
			{
				choice --;
				event_user(1);
			}
		}
		if (key_pressed(KEY.CONFIRM))
		{
			if (choice <= 7)
			{
				screen = 201;
				tween_stop(id, "bind_desc_alpha");
				tween_start(id, "bind_desc_alpha", 0, 1, 0, 0, 15);
			}
			else
			if (choice = 8)
			{
				key_bind_reset();
				screen = -1;
				event_user(0);
				screen = 20;
				event_user(0);
			}
			else
			{
				choice = 0;
				screen = 2;
				flag_save(FLAG_TYPE.SETTINGS);
				event_user(0);
			}
		}
	}
	else
		if (screen = 201)
		{
			if (keyboard_check_pressed(vk_anykey))
			{
				if !(keyboard_check_pressed(vk_escape) || gamepad_button_check_pressed(0, gp_start))
				{
					switch choice
					{
						case 0:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP, keyboard_key);
						break;
						case 2:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN, keyboard_key);
						break;
						case 4:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT, keyboard_key);
						break;
						case 6:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT, keyboard_key);
						break;
						case 1:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM, keyboard_key);
						break;
						case 3:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL, keyboard_key);
						break;
						case 5:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP, keyboard_key);
						break;
						case 7:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.GRAPPLE, keyboard_key);
						break;
					}
				}
				key_bind_load();
				tween_stop(id, "bind_desc_alpha");
				tween_start(id, "bind_desc_alpha", bind_desc_alpha, 0, 0, 0, 15);
				event_user(0);
				screen = 20;
				event_user(0);
			}
		}
	else
	if (screen = 21)
	{
		if (key_pressed(KEY.UP))
		{
			if (choice > 1)
			{
				if (choice <= 7)
				{
					choice -= 2;
					event_user(1);
				}
				else
				{
					choice --;
					event_user(1);
				}
			}
		}
		if (key_pressed(KEY.DOWN))
		{
			if (choice <= 6)
			{
				choice += 2;
				event_user(1);
			}
			else
			if (choice = 7 || choice = 8)
			{
				choice ++;
				event_user(1)
			}
		}
		if (key_pressed(KEY.RIGHT))
		{
			if (choice mod 2 = 0 && choice <= 6)
			{
				choice ++;
				event_user(1);
			}
		}
		if (key_pressed(KEY.LEFT))
		{
			if (choice mod 2 != 0 && choice <= 7)
			{
				choice --;
				event_user(1);
			}
		}
		if (key_pressed(KEY.CONFIRM))
		{
			if (choice <= 7)
			{
				screen = 211;
				tween_stop(id, "bind_desc_alpha");
				tween_start(id, "bind_desc_alpha", 0, 1, 0, 0, 15);
			}
			else
			if (choice = 8)
			{
				key_bind_reset_gp();
				screen = -1;
				event_user(0);
				screen = 21;
				event_user(0);
			}
			else
			{
				choice = 0;
				screen = 2;
				flag_save(FLAG_TYPE.SETTINGS);
				event_user(0);
			}
		}
	}
	else
		if (screen = 211)
		{
			var _gp_button = 0;
			for (var i = gp_face1; i <= gp_padr; i ++;)
			{
				if (gamepad_button_check(0, i))
				{
					_gp_button = i;
					break;
				}
			}
			
			if (gamepad_button_check_pressed(0, _gp_button) || keyboard_check_pressed(vk_escape))
			{
				if !(keyboard_check_pressed(vk_escape) || gamepad_button_check_pressed(0, gp_start))
				{
					switch choice
					{
						case 0:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP_GP, _gp_button);
						break;
						case 2:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN_GP, _gp_button);
						break;
						case 4:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT_GP, _gp_button);
						break;
						case 6:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT_GP, _gp_button);
						break;
						case 1:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM_GP, _gp_button);
						break;
						case 3:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL_GP, _gp_button);
						break;
						case 5:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP_GP, _gp_button);
						break;
						case 7:
							flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.GRAPPLE_GP, _gp_button);
						break;
					}
				}
				key_bind_load();
				tween_stop(id, "bind_desc_alpha");
				tween_start(id, "bind_desc_alpha", bind_desc_alpha, 0, 0, 0, 15);
				event_user(0);
				screen = 21;
				event_user(0);
			}
		}
else
//languege
if (screen = 3)
{
	if (key_pressed(KEY.UP))
	{
		if (choice > 0)
		{
			choice --;
			event_user(1);
		}
	}
	if (key_pressed(KEY.DOWN))
	{
		if (choice < 1)
		{
			choice ++;
			event_user(1);
		}
	}
	if (key_pressed(KEY.CONFIRM))
	{
		flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LANGUEGE, choice);
		flag_save(FLAG_TYPE.SETTINGS);
		choice = 2;
		screen = 0;
		event_user(0);
	}
}
else
//videos
if (screen = 4)
{
	if (key_pressed(KEY.UP))
	{
		if (choice > 0)
		{
			choice --;
			event_user(1);
		}
	}
	if (key_pressed(KEY.DOWN))
	{
		if (choice < 4)
		{
			choice ++;
			event_user(1);
		}
	}
	
	if (choice = 0)
	{
		var _type = FLAG_TYPE.SETTINGS;
		var i = 0;
		if (key_held(KEY.RIGHT))
		{
			i = flag_get(_type, FLAG_SETTINGS.BRIGHTNESS);
			if (i < 1)
			{
				flag_set(_type, FLAG_SETTINGS.BRIGHTNESS, i + 0.01);
			}
		}
		if (key_held(KEY.LEFT))
		{
			i = flag_get(_type, FLAG_SETTINGS.BRIGHTNESS);
			if (i > 0)
			{
				flag_set(_type, FLAG_SETTINGS.BRIGHTNESS, i - 0.01);
			}
		}
	}
	
	if (key_pressed(KEY.CONFIRM))
	{
		switch choice
		{
			case 1:
				flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.FULLSCREEN, !flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.FULLSCREEN));
			break;
			case 2:
				flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.VSYNC, !flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.VSYNC));
				display_reset(0, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.VSYNC));
					instance_destroy(txt_video_switch);
					var _switch = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.VSYNC);
					txt_video_switch = text_writing(280, 220, 0, (_switch = true ? "settings.on" : "settings.off"));
			break;
			case 3:
				flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.SHADER, !flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.SHADER));
			break;
			case 4:
				choice = 3;
				screen = 0;
				flag_save(FLAG_TYPE.SETTINGS);
				event_user(0);
			break;
		}
	}
}

if (instance_exists(txt_controller_lost)) txt_controller_lost.overwrite_alpha -= 0.01;