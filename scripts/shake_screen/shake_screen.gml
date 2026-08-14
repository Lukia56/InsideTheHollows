/// @arg shake_x
/// @arg shake_y
/// @arg shake_x_duration*
/// @arg shake_y_duration*
/// @arg shake_x_decrease*
/// @arg shake_y_decrease*
function shake_screen(){
	var _shake_x = argument[0];
	var _shake_y = argument[1];
	var _shake_x_duration = 0;
	if (argument_count > 2) _shake_x_duration = argument[2];
	var _shake_y_duration = 0;
	if (argument_count > 3) _shake_y_duration = argument[3];
	var _shake_x_decrease = 1;
	if (argument_count > 4) _shake_x_decrease = argument[4];
	var _shake_y_decrease = 1;
	if (argument_count > 5) _shake_y_decrease = argument[5];
	
	camera.shake_x			= _shake_x;
	camera.shake_y			= _shake_y;
	camera.shake_x_duration = _shake_x_duration;
	camera.shake_y_duration = _shake_y_duration;
	camera.shake_x_decrease = _shake_x_decrease;
	camera.shake_y_decrease = _shake_y_decrease;
	camera.shake_x_pos = 0;
	camera.shake_y_pos = 0;
}