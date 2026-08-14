function key_bind_reset(){
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP, vk_up);
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN, vk_down);
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT, vk_right);
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT, vk_left);
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM, ord("C"));
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL, ord("X"));
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.PAUSE, vk_escape);
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP, vk_up);
	flag_set(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.GRAPPLE, ord("Z"));
	
	key_bind_load();
}