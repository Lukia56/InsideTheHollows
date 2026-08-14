/// @arg type
function flag_load(){
	var _type = argument[0];
	
	var _path = flag_get_path(_type);
	
	if (file_exists(_path))
	{
		var _file = file_text_open_read(_path);
		var _str = file_text_read_string(_file);

		flag_read(_type, _str);

		file_text_close(_file);
	}
}