/// @arg start_alpha
/// @arg end_alpha
/// @arg time
/// @arg color*
function fade_start(){
	var _start = argument[0];
	var _end = argument[1];
	var _time = argument[2];
	var _color = -1;
	if (argument_count > 3){
		_color = argument[3];
	}
	
	tween_start(fade, "alpha", _start, _end, 0, 0, _time);
	if (_color != -1){
		fade.color = _color;
	}
}