switch (cmd[0])
{
	case "alpha":
		if (is_real(cmd[1]))
		{
			alpha = real(cmd[1]);
		}
	break;
	
	case "angle":
		if (is_real(cmd[1]))
		{
			angle = real(cmd[1]);
		}
	break;
	
	case "sprite":
		if (is_string(cmd[1]))
		{
			sprite = asset_get_index(cmd[1]);
			subimg = cmd[2];
			char = "";
			event_user(0);
			sprite = -1;
		}
	break;
	
	case "color":
		if (is_string(cmd[1]))
		{
			switch (cmd[1])
			{
				case "white":
					color[0] = c_white;
					color[1] = c_white;
					color[2] = c_white;
					color[3] = c_white;
				break;
				case "gray":
					color[0] = c_gray;
					color[1] = c_gray;
					color[2] = c_gray;
					color[3] = c_gray;
				break;
				case "black":
					color[0] = c_black;
					color[1] = c_black;
					color[2] = c_black;
					color[3] = c_black;
				break;
				case "red":
					color[0] = c_red;
					color[1] = c_red;
					color[2] = c_red;
					color[3] = c_red;
				break;
				case "orange":
					color[0] = c_orange;
					color[1] = c_orange;
					color[2] = c_orange;
					color[3] = c_orange;
				break;
				case "yellow":
					color[0] = c_yellow;
					color[1] = c_yellow;
					color[2] = c_yellow;
					color[3] = c_yellow;
				break;
				case "lime":
					color[0] = c_lime;
					color[1] = c_lime;
					color[2] = c_lime;
					color[3] = c_lime;
				break;
				case "green":
					color[0] = c_green;
					color[1] = c_green;
					color[2] = c_green;
					color[3] = c_green;
				break;
				case "aqua":
					color[0] = c_aqua;
					color[1] = c_aqua;
					color[2] = c_aqua;
					color[3] = c_aqua;
				break;
				case "blue":
					color[0] = c_blue;
					color[1] = c_blue;
					color[2] = c_blue;
					color[3] = c_blue;
				break;
				case "purple":
					color[0] = c_purple;
					color[1] = c_purple;
					color[2] = c_purple;
					color[3] = c_purple;
				break;
			}
		}
	break;
	
	case "clear":
		event_user(2);
	break;
	
	case "depth":
		if (is_real(cmd[1]))
		{
			depth = real(cmd[1]);
		}
	break;
	
	case "effect":
		if (is_real(cmd[1]))
		{
			effect = real(cmd[1]);
		}
	break;
	
	case "font":
		if (is_real(cmd[1]))
		{
			font = real(cmd[1]);
		}
	break;
	
	case "gui":
		if (is_bool(cmd[1]))
		{
			gui = bool(cmd[1]);
		}
	break;
	
	case "pause":
		if (is_real(cmd[1]))
		{
			pause_cmd = real(cmd[1]);
		}
	break;
	
	case "skip":
		skip_text = true;
	break;
	
	case "space_x":
		if (is_real(cmd[1]))
		{
			space_x = real(cmd[1]);
		}
	break;
	
	case "space_y":
		if (is_real(cmd[1]))
		{
			space_y = real(cmd[1]);
		}
	break;
	
	case "speed":
		if (is_real(cmd[1]))
		{
			text_speed = real(cmd[1]);
		}
	break;
	
	case "scale":
		if (is_real(cmd[1]))
		{
			xscale = real(cmd[1]);
			yscale = real(cmd[1]);
		}
	break;
	
	case "xscale":
		if (is_real(cmd[1]))
		{
			xscale = real(cmd[1]);
		}
	break;
	
	case "yscale":
		if (is_real(cmd[1]))
		{
			yscale = real(cmd[1]);
		}
	break;
	
	case "confirmable":
		if (is_bool(cmd[1]))
		{
			confirmable = bool(cmd[1]);
		}
	break;
	
	case "skippable":
		if (is_bool(cmd[1]))
		{
			skippable = bool(cmd[1]);
		}
	break;
}