/// @arg type
function flag_get_path(){
	var _type = argument[0];
	
	var _path = "savedata";
	switch _type
	{
		case FLAG_TYPE.STATIC:
			_path += "/static";
		break;
		case FLAG_TYPE.DYNAMIC:
			_path += "/dynamic";
		break;
		case FLAG_TYPE.SETTINGS:
			_path += "/settings";
		break;
	}
	
	return _path;
}