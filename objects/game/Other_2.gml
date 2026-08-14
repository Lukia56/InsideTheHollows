bgm_init();
flag_init();
key_init();
lpf_init();
sfx_init();
tween_init();
player_cp_init();

global.gameplay_timer = 0;
global.gameplay_deathcount = 0;

if (!file_exists(flag_get_path(FLAG_TYPE.SETTINGS)))
{
	flag_reset();
}
else
{
	flag_load(FLAG_TYPE.SETTINGS);
	key_bind_load();
	display_reset(0, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.VSYNC));
}

instance_create_depth(0, 0, 0, camera);
instance_create_depth(0, 0, 0, fade);
instance_create_depth(0, 0, -100, obj_transition);
instance_create_depth(0, 0, 0, pause);

global.debug_mode = false;

room_goto_next();