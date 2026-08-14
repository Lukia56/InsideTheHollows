/// @arg x
/// @arg y
/// @arg depth
/// @arg text_id
function text_writing(){
	var _x = argument[0];
	var _y = argument[1];
	var _depth = argument[2];
	var _text_id = argument[3];
	
	var _inst = instance_create_depth(_x, _y, _depth, obj_text_typer);
	with (_inst)
	{
		if (flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.LANGUEGE) = LANG.ENGLISH)
		{
			scr_text_data_eng(_text_id);
		}
		else
		{
			scr_text_data_jp(_text_id);
		}
	}
	
	return _inst;
}