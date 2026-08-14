/// @arg input
/// @arg key
function key_bind_vk(){
	var _input = argument[0];
	var _key = argument[1];
	
	var _map = global.key_map;
	if (ds_map_exists(_map, _input))
	{
		ds_map_replace(_map, _input, _key);
	}
	else
	{
		ds_map_add(_map, _input, _key);
	}
}