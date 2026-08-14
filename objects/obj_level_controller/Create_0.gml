//instance_create_layer(0, 0, "Controller", obj_bloom);
//instance_create_layer(0, 0, "Light", obj_light_render);

//fake tile
flag_set(FLAG_TYPE.TEMP, FLAG_TEMP.FAKETILE_ALPHA, 1);

var _layer = layer_get_all();

for (var i = 0; i < array_length(_layer); i ++;)
{
	var _name = layer_get_name(_layer[i]);
	if (_name != "")
	{
		var _name_split = string_split(_name, "_");
	
		if (_name_split[0] = "Fake")
		{
			layer_script_begin(_name, fake_tiles_set_alpha);
			layer_script_end(_name, fake_tiles_reset_alpha);
		}
	}
}