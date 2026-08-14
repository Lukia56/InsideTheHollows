/// @arg id
function sfx_get_index(){
	var _id = argument[0];
	var _map = global.sfx_id;
	
	var _list = ds_map_find_value(_map, _id);
	var _size = ds_list_size(_list);
	var _sfx = ds_list_find_value(_list, irandom(_size - 1));
	
	return _sfx;
}