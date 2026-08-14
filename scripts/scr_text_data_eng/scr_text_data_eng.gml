function scr_text_data_eng(){
	var _id = argument[0];
	
	var _menu_prefix = "<gui true><skip><scale 2>";
	var _dialog_prefix = "<gui true><confirmable true><skippable true>";
	
	switch (_id)
	{
		#region test
			case "test.0":
				scr_text_add("This is test text 0.");
				scr_text_add("This text typer is better!");
			break;
			case "test.effect":
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.FLOAT) + ">This is a float effect test.");
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.ROTATE) + ">This is a rotate effect test.");
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.SHAKE) + ">This is a shake effect test.");
				scr_text_add(_dialog_prefix + "<effect " + string(EFF.NONE) + ">This is no effect test.");
			break;
		#endregion
		
		#region menu
			case "menu.start":
				scr_text_add(_menu_prefix + "START");
			break;
			case "menu.settings":
				scr_text_add(_menu_prefix + "SETTINGS");
			break;
			case "menu.quit":
				scr_text_add(_menu_prefix + "QUIT");
			break;
			
			case "settings.title":
				scr_text_add(_menu_prefix + "Settings");
			break;
			
			case "settings.audio":
				scr_text_add(_menu_prefix + "Audio");
			break;
				case "settings.master":
					scr_text_add(_menu_prefix + "Master Volume");
				break;
				case "settings.bgm":
					scr_text_add(_menu_prefix + "BGM");
				break;
				case "settings.env":
					scr_text_add(_menu_prefix + "Environment");
				break;
				case "settings.se":
					scr_text_add(_menu_prefix + "Sound Effect");
				break;
			
			case "settings.controls":
				scr_text_add(_menu_prefix + "Controls");
			break;
				case "settings.keyboard":
					scr_text_add(_menu_prefix + "Keyboard");
				break;
				case "settings.controller":
					scr_text_add(_menu_prefix + "Controller");
				break;
					case "settings.button_up":
						scr_text_add(_menu_prefix + "Up： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP)));
					break;
					case "settings.button_down":
						scr_text_add(_menu_prefix + "Down： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN)));
					break;
					case "settings.button_right":
						scr_text_add(_menu_prefix + "Right： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT)));
					break;
					case "settings.button_left":
						scr_text_add(_menu_prefix + "Left： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT)));
					break;
					case "settings.button_confirm":
						scr_text_add(_menu_prefix + "Confirm： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM)));
					break;
					case "settings.button_cancel":
						scr_text_add(_menu_prefix + "Cancel： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL)));
					break;
					case "settings.button_pause":
						scr_text_add(_menu_prefix + "Pause： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.PAUSE)));
					break;
					case "settings.button_jump":
						scr_text_add(_menu_prefix + "Jump： " + key_script(flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP)));
					break;
					case "settings.default":
						scr_text_add(_menu_prefix + "Default");
					break;
			
			case "settings.lang":
				scr_text_add(_menu_prefix + "Languege");
			break;
				case "settings.jp":
					scr_text_add(_menu_prefix + "日本語");
				break;
				case "settings.en":
					scr_text_add(_menu_prefix + "English");
				break;

			case "settings.videos":
				scr_text_add(_menu_prefix + "Videos");
			break;
				case "settings.brightness":
					scr_text_add(_menu_prefix + "Brightness");
				break;
				case "settings.fullscreen":
					scr_text_add(_menu_prefix + "Full Screen");
				break;
				case "settings.vsync":
					scr_text_add(_menu_prefix + "Vsync");
				break;
			
			case "settings.back":
				scr_text_add(_menu_prefix + "Back");
			break;
			case "settings.done":
				scr_text_add(_menu_prefix + "Done");
			break;
			case "settings.on":
				scr_text_add(_menu_prefix + "ON");
			break;
			case "settings.off":
				scr_text_add(_menu_prefix + "OFF");
			break;
		#endregion
	}
}