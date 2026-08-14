/// @arg input
function key_unbind_gp(){
	var _input = argument[0];
	
	var _map = global.key_gp_map;
	if (ds_map_exists(_map, _input))
	{
		ds_map_delete(_map, _input);
	}
}