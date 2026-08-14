/// @arg flag_type
function flag_save(){
	var _type = argument[0];
	
	var _path = flag_get_path(_type);
	var _file = file_text_open_write(_path);
	var _str = flag_write(_type);
	
	file_text_write_string(_file, _str);
	
	file_text_close(_file);
}