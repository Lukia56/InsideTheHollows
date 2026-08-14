function key_uninit(){
	var _map = global.key_map;
	repeat (ds_map_size(_map))
	{
		var _input = ds_map_find_first(_map);
		key_unbind(_input);
	}
	ds_map_destroy(global.key_map);
}