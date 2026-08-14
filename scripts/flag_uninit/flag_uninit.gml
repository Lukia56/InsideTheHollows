function flag_uninit(){
	var _map = global.flag_map;
	
	while (!ds_map_empty(_map))
	{
		var _type = ds_map_find_first(_map);
		var _map_type = ds_map_find_value(_map, _type);
		ds_map_destroy(_map_type);
		ds_map_delete(_map, _type);
	}
	ds_map_destroy(_map);
}