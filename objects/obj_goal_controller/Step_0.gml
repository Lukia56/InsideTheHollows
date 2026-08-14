if (screen = 0)
{
	time ++;

	if (time = 60)
	{
		instance_create_depth(320, -160, -1, obj_diary);
	}
	if (time > 60)
	{
		if (key_pressed(KEY.CONFIRM))
		{
			screen = 1;
			obj_diary.movement = 1;
		}
	}
	if (time = 120)
	{
		screen = 1;
	}
}
else
if (screen = 1)
{
	if (key_pressed(KEY.CONFIRM))
	{
		screen = -1;
		if (room = rm_level_dark)
		{
			alarm[0] = 60;
			fade_start(0, 1, 60, c_white);
		}	
		else
		{
			alarm[1] = 60;
			bgm_set_volume(0, 60);
			trans_start(rm_stage_selection);
		}
	}
}

if (alpha < 0.5) alpha += 0.05;