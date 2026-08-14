/// @arg id
/// @arg index0
/// @arg index1
/// @arg ...
function sfx_set_index(){
	var _id = argument[0];
	
	var _map = global.sfx_id;
	
	ds_map_add(_map, _id, ds_list_create());
	var _sfx_list = ds_map_find_value(_map, _id);
	
	var i = 1;
	repeat (argument_count - 1)
	{
		ds_list_add(_sfx_list, argument[i]);
		i ++;
	}
}