char_x = 0;
char_y = 0;
break_count = 0;

var i = 0;
repeat (ds_list_size(inst_list)){
	var _inst = ds_list_find_value(inst_list, i);
	if (instance_exists(_inst)){
		instance_destroy(_inst);
	}
	i ++;
}

ds_list_clear(inst_list);