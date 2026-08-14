/// @arg x
/// @arg y
function block_place_enabled(){
	var _xx = argument[0];
	var _yy = argument[1];
	
	var _list = ds_list_create();
	ds_list_clear(_list);
	var _num = instance_place_list(_xx, _yy, obj_block, _list, false);
	
	var i = 0;
	repeat (_num)
	{
		var _inst = _list[| i];
		if (instance_exists(_inst))
		{
			if (_inst.enabled = true)
			{
				return true;
			}
		}
		i ++;
	}
	
	ds_list_destroy(_list);
	
	return false;
}