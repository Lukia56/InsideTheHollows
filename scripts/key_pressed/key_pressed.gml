/// @arg input
function key_pressed(){
	var _input = argument[0];
	
	var _vk = key_get_vk(_input);
	var _gp = key_get_gp(_input);
	
	return (keyboard_check_pressed(_vk) || gamepad_button_check_pressed(0, _gp));
}