if (screen = 0)
{
	if (key_pressed(KEY.UP))
	{
		choice --;
		if (choice < 0)
		{
			choice = 2;
		}
		event_user(1);
	}
	if (key_pressed(KEY.DOWN))
	{
		choice ++;
		if (choice > 2)
		{
			choice = 0;
		}
		event_user(1);
	}
	if (key_pressed(KEY.CONFIRM))
	{
		switch choice
		{
			case 0://start
				trans_start(rm_stage_selection);
				flag_load(FLAG_TYPE.STATIC);
				event_user(2);
				screen = 1;
			break;
			case 1://settings
				trans_start(rm_settings);
				event_user(2);
				screen = 1;
			break;
			case 2://quit
				game_end();
			break;
		}
	}
}