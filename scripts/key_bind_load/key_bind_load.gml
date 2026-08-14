function key_bind_load(){
	var _map = global.key_map;
	repeat (ds_map_size(_map))
	{
		var _input = ds_map_find_first(_map);
		key_unbind(_input);
	}
	
	var _map = global.key_gp_map;
	repeat (ds_map_size(_map))
	{
		var _input = ds_map_find_first(_map);
		key_unbind_gp(_input);
	}
	
	key_bind_vk(KEY.UP, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP));
	key_bind_vk(KEY.DOWN, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN));
	key_bind_vk(KEY.RIGHT, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT));
	key_bind_vk(KEY.LEFT, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT));
	key_bind_vk(KEY.CONFIRM, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM));
	key_bind_vk(KEY.CANCEL, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL));
	key_bind_vk(KEY.PAUSE, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.PAUSE));
	key_bind_vk(KEY.JUMP, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP));
	key_bind_vk(KEY.GRAPPLE, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.GRAPPLE));
	
	key_bind_gp(KEY.UP, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.UP_GP));
	key_bind_gp(KEY.DOWN, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.DOWN_GP));
	key_bind_gp(KEY.RIGHT, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.RIGHT_GP));
	key_bind_gp(KEY.LEFT, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LEFT_GP));
	key_bind_gp(KEY.CONFIRM, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CONFIRM_GP));
	key_bind_gp(KEY.CANCEL, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.CANCEL_GP));
	key_bind_gp(KEY.PAUSE, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.PAUSE_GP));
	key_bind_gp(KEY.JUMP, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.JUMP_GP));
	key_bind_gp(KEY.GRAPPLE, flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.GRAPPLE_GP));
}