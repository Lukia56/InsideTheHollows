/// @arg input
function key_get_gp(){
	var _input = argument[0];
	
	var _map = global.key_gp_map;
	var _key = -1;
	if (ds_map_exists(_map, _input))
	{
		_key = ds_map_find_value(_map, _input);
	}
	else
	{
		_key = -1;
	}
	
	return _key;
}