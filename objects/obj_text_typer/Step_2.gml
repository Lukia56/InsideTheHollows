if (pause_cmd > 0)
{
	pause_cmd --;
}
else
if (pause_time > 0)
{
	pause_time --;
}
else
{
	do
	{
		if (char_i <= string_length(text[array]))
		{
			while ((string_char_at(text[array], char_i) = "<" || string_char_at(text[array], char_i) = "&") && char_i <= string_length(text[array]) && (pause_cmd = 0 || skip_text))
			{
				//command
				while (string_char_at(text[array], char_i) = "<" && char_i <= string_length(text[array]) && (pause_cmd = 0 || skip_text))
				{
					char_i ++;
					cmd = -1;
					
					var _cmd_text = "";
					var _cmd_char = "";
					var _cmd_array = 0;
					while (char_i <= string_length(text[array]))
					{
						_cmd_char = string_char_at(text[array], char_i);
						if (_cmd_char = ">" || _cmd_char = " ")
						{
							if (array_length(cmd) > 0)
							{
								if (_cmd_text = "true" || _cmd_text = "false")
								{
									_cmd_text = bool(_cmd_text);
								}
								else
								if (string_digits(_cmd_text) != "")
								{
									_cmd_text = real(_cmd_text);
								}
							}
							cmd[_cmd_array] = _cmd_text;
							_cmd_array ++;
							_cmd_text = "";
						}
						else
						{
							_cmd_text += _cmd_char;
						}
						if (_cmd_char = ">")
						{
							event_user(3);
							char_i ++;
							break;
						}
						char_i ++;
					}
				}
				//new line
				while (string_char_at(text[array], char_i) = "&" && char_i <= string_length(text[array]) && (pause_cmd = 0 || skip_text))
				{
					event_user(1);
					char_i ++;
				}
			}
			//create character
			if (char_i <= string_length(text[array]) && (pause_cmd = 0 || skip_text))
			{
				char = string_char_at(text[array], char_i);
				event_user(0);
				char_i ++;
				pause_time = text_speed;
			}
		}
	}
	until (char_i > string_length(text[array]) || !skip_text);
}

//input key
if (key_pressed(KEY.CONFIRM) && confirmable && char_i >= string_length(text[array]))
{
	if (array < array_length(text) - 1)
	{
		array ++;
		char_i = 1;
		skip_text = false;
		event_user(2);
	}
	else
	{
		instance_destroy();
	}
}
if (key_pressed(KEY.CANCEL) && skippable)
{
	skip_text = true;
	pause_time = 0;
}

//position fix
if (x != xprevious || y != yprevious)
{
	var _x_fix = x - xprevious;
	var _y_fix = y - yprevious;
	var i = 0;
	repeat (ds_list_size(inst_list))
	{
		var _inst = inst_list[| i];
		if (instance_exists(_inst))
		{
			_inst.x += _x_fix;
			_inst.y += _y_fix;
		}
		i ++;
	}
}

//color, alpha fix
if (overwrite_alpha_enable || overwrite_color_enable)
{
	var i = 0;
	repeat (ds_list_size(inst_list))
	{
		var _inst = inst_list[| i];
		if (instance_exists(_inst))
		{
			if (overwrite_alpha_enable)
			{
			_inst.alpha = overwrite_alpha;
			}
		
			if (overwrite_color_enable)
			{
				if (is_array(overwrite_color))
				{
					_inst.color[0] = overwrite_color[0];
					_inst.color[1] = overwrite_color[1];
					_inst.color[2] = overwrite_color[2];
					_inst.color[3] = overwrite_color[3];
				}
				else
				{
					_inst.color[0] = overwrite_color;
					_inst.color[1] = overwrite_color;
					_inst.color[2] = overwrite_color;
					_inst.color[3] = overwrite_color;
				}
			}
		}	
		i ++;
	}
	}

pre_color[0] = color[0];
pre_color[1] = color[1];
pre_color[2] = color[2];
pre_color[3] = color[3];