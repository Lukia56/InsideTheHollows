choice = 0;
screen = 0;

txt_title = noone;
txt_content = noone;

txt_audio = noone;
txt_controls = noone;
txt_lang = noone;
txt_videos = noone;
txt_back = noone;

txt_master = noone;
txt_bgm = noone;
txt_env = noone;
txt_se = noone;
inst_slider[0] = noone;
inst_slider[1] = noone;
inst_slider[2] = noone;
inst_slider[3] = noone;
txt_audio_done = noone;

txt_keyboard = noone;
txt_controller = noone;
txt_controller_lost = noone;
txt_contorls_done = noone;

txt_up = noone;
txt_down = noone;
txt_right = noone;
txt_left = noone;
txt_confirm = noone;
txt_cancel = noone;
txt_jump = noone;
txt_grapple = noone;
txt_default = noone;
txt_keyboard_done = noone;
bind_desc_alpha = 0;

txt_jp = noone;
txt_en = noone;

txt_brightness = noone;
txt_fullscreen = noone;
txt_vsync = noone;
txt_shader = noone;
txt_video_switch = noone;
txt_video_done = noone;
inst_slider[4] = noone;

xoff = 0;

gear_rot = 0;

instance_create_depth(0, 0, 100, obj_settings_bg);
instance_create_depth(640, 360, 0, obj_settings_gear);
txt_title = text_writing(270, 20, 0, "settings.title");

event_user(0);
alarm[0] = 1;