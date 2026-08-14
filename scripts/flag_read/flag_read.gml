/// @arg type
/// @arg str
function flag_read(){
	var _type = argument[0];
	var _str = argument[1];
	
	var _map = global.flag_map;
	var _map_type = -1;
	if (ds_map_exists(_map, _type))
	{
		_map_type = ds_map_find_value(_map, _type);
		ds_map_clear(_map_type);
	}
	else
	{
		_map_type = ds_map_create();
		ds_map_add(_map, _type, _map_type);
	}
	
	ds_map_read(_map_type, _str);
}