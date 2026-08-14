function sfx_uninit(){
	var _map = global.sfx_id;
	
	while (!ds_map_empty(_map))
	{
		var _type = ds_map_find_first(_map);
		var _list = ds_map_find_value(_map, _type);
		ds_list_destroy(_list);
		ds_map_delete(_map, _type);
	}
	ds_map_destroy(_map);
}