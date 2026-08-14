/// @arg target
/// @arg val_name*
function tween_stop(){
	var _target = argument[0];
	var _val_name = "";
	if (argument_count > 0)
	{
		_val_name = argument[1];
	}

	if (instance_exists(obj_tween))
	{
		var _list = global.tween_list;
		ds_list_clear(_list);
		for (var i = 0; i < instance_number(obj_tween); i ++;)
		{
			var _inst = instance_find(obj_tween, i);
			ds_list_add(_list, _inst);
		}
		
		if (tween_exists(_target, _val_name))
		{
			var i = 0;
			repeat (ds_list_size(_list))
			{
				var _inst = _list[| i];
				if (_inst.target = _target)
				{
					if (_val_name = "" || _inst.val_name = _val_name)
					{
						instance_destroy(_inst);
					}
				}
				i ++;
			}
		}
	}
}