/// @arg type
function flag_write(){
	var _type = argument[0];
	
	var _map = global.flag_map;
	var _map_type = -1;
	if (ds_map_exists(_map, _type))
	{
		_map_type = ds_map_find_value(_map, _type);
	}
	else
	{
		_map_type = ds_map_create();
		ds_map_add(_map, _type, _map_type);
	}
	
	return ds_map_write(_map_type);
}