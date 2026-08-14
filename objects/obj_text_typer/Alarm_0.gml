var i = 0;
repeat (ds_list_size(inst_list))
{
	var _inst = inst_list[| i];
	if (instance_exists(_inst))
	{
		_inst.alpha = overwrite_alpha;
		
		if (is_array(overwrite_color))
		{
			_inst.color[0] = overwrite_color[0];
			_inst.color[1] = overwrite_color[1];
			_inst.color[2] = overwrite_color[2];
			_inst.color[3] = overwrite_color[3];
		}
		else
		{
			_inst.color[0] = overwrite_color;
			_inst.color[1] = overwrite_color;
			_inst.color[2] = overwrite_color;
			_inst.color[3] = overwrite_color;
		}
	}	
	i ++;
}