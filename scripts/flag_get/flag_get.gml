/// @arg type
/// @arg key
function flag_get(){
	var _type = argument[0];
	var _key = argument[1];
	
	var _map = global.flag_map;
	var _map_type = -1;
	var _result = 0;
	if (ds_map_exists(_map, _type))
	{
		_map_type = ds_map_find_value(_map, _type);
		
		if (ds_map_exists(_map_type, _key))
		{
			_result = ds_map_find_value(_map_type, _key);
		}
	}

	return _result;
}