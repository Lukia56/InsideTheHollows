if (screen = 0)
{
	txt_audio = text_writing(90, 140, 0, "settings.audio");
	txt_controls = text_writing(340, 140, 0, "settings.controls");
	txt_lang = text_writing(90, 180, 0, "settings.lang");
	txt_videos = text_writing(340, 180, 0, "settings.videos");
	txt_back = text_writing(90, 240, 0, "settings.back");
	event_user(1);
}
else
{
	instance_destroy(txt_audio);
	instance_destroy(txt_controls);
	instance_destroy(txt_lang);
	instance_destroy(txt_videos);
	instance_destroy(txt_back);
}
if (screen = 1)
{
	txt_master = text_writing(90, 140, 0, "settings.master");
	txt_bgm = text_writing(90, 180, 0, "settings.bgm");
	txt_env = text_writing(90, 220, 0, "settings.env");
	txt_se = text_writing(90, 260, 0, "settings.se");
	txt_audio_done = text_writing(115, 300, 0, "settings.done");
	inst_slider[0] = instance_create_depth(280, 150, 0, obj_settings_slider);
	inst_slider[0].target = FLAG_SETTINGS.MASTER_VOL;
	inst_slider[1] = instance_create_depth(280, 190, 0, obj_settings_slider);
	inst_slider[1].target = FLAG_SETTINGS.BGM_VOL;
	inst_slider[2] = instance_create_depth(280, 230, 0, obj_settings_slider);
	inst_slider[2].target = FLAG_SETTINGS.ENV_VOL;
	inst_slider[3] = instance_create_depth(280, 270, 0, obj_settings_slider);
	inst_slider[3].target = FLAG_SETTINGS.SE_VOL;
	event_user(1);
}
else
{
	instance_destroy(txt_master);
	instance_destroy(txt_bgm);
	instance_destroy(txt_env);
	instance_destroy(txt_se);
	instance_destroy(txt_audio_done);
	instance_destroy(obj_settings_slider);
}
if (screen = 2)
{
	txt_keyboard = text_writing(90, 140, 0, "settings.keyboard");
	txt_controller = text_writing(90, 180, 0, "settings.controller");
	txt_controller_lost = text_writing(320, 180, 0, "settings.controller_lost");
	txt_controller_lost.overwrite_alpha_enable = true;
	txt_controller_lost.overwrite_alpha = 0;
	txt_contorls_done = text_writing(90, 220, 0, "settings.back");
	event_user(1);
}
else
{
	instance_destroy(txt_keyboard);
	instance_destroy(txt_controller);
	instance_destroy(txt_controller_lost);
	instance_destroy(txt_contorls_done);
}
	if (screen = 20)
	{
		txt_up = text_writing(90, 100, 0, "settings.key_up");
		txt_down = text_writing(90, 140, 0, "settings.key_down");
		txt_right = text_writing(90, 180, 0, "settings.key_right");
		txt_left = text_writing(90, 220, 0, "settings.key_left");
		txt_confirm = text_writing(340, 100, 0, "settings.key_confirm");
		txt_cancel = text_writing(340, 140, 0, "settings.key_cancel");
		txt_jump = text_writing(340, 180, 0, "settings.key_jump");
		txt_grapple = text_writing(340, 220, 0, "settings.key_grapple");
		txt_default = text_writing(200, 260, 0, "settings.default");
		txt_keyboard_done = text_writing(270, 300, 0, "settings.done");
		event_user(1);
	}
	else
	if (screen = 21)
	{
		txt_up = text_writing(90, 100, 0, "settings.button_up");
		txt_down = text_writing(90, 140, 0, "settings.button_down");
		txt_right = text_writing(90, 180, 0, "settings.button_right");
		txt_left = text_writing(90, 220, 0, "settings.button_left");
		txt_confirm = text_writing(340, 100, 0, "settings.button_confirm");
		txt_cancel = text_writing(340, 140, 0, "settings.button_cancel");
		txt_jump = text_writing(340, 180, 0, "settings.button_jump");
		txt_grapple = text_writing(340, 220, 0, "settings.button_grapple");
		txt_default = text_writing(200, 260, 0, "settings.default");
		txt_keyboard_done = text_writing(270, 300, 0, "settings.done");
		event_user(1);
	}
	else
	{
		instance_destroy(txt_up);
		instance_destroy(txt_down);
		instance_destroy(txt_right);
		instance_destroy(txt_left);
		instance_destroy(txt_confirm);
		instance_destroy(txt_cancel);
		instance_destroy(txt_jump);
		instance_destroy(txt_grapple);
		instance_destroy(txt_default);
		instance_destroy(txt_keyboard_done);
	}
if (screen = 3)
{
	txt_jp = text_writing(90, 140, 0, "settings.jp");
	txt_en = text_writing(90, 180, 0, "settings.en");
	event_user(1);
}
else
{
	instance_destroy(txt_jp);
	instance_destroy(txt_en);
}
if (screen = 4)
{
	txt_brightness = text_writing(90, 140, 0, "settings.brightness");
	inst_slider[4] = instance_create_depth(280, 150, 0, obj_settings_slider);
	inst_slider[4].target = FLAG_SETTINGS.BRIGHTNESS;
	txt_fullscreen = text_writing(90, 180, 0, "settings.fullscreen");
	txt_vsync = text_writing(90, 220, 0, "settings.vsync");
	var _switch = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.VSYNC);
	txt_video_switch = text_writing(280, 220, 0, (_switch = true ? "settings.on" : "settings.off"));
	txt_shader = text_writing(90, 260, 0, "settings.shader");
	txt_video_done = text_writing(90, 340, 0, "settings.done");
	event_user(1);
}
else
{
	instance_destroy(txt_brightness);
	instance_destroy(inst_slider[4]);
	instance_destroy(txt_fullscreen);
	instance_destroy(txt_vsync);
	instance_destroy(txt_video_switch);
	instance_destroy(txt_shader);
	instance_destroy(txt_video_done);
}