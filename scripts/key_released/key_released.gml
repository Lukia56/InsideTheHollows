/// @arg input
function key_released(){
	var _input = argument[0];
	
	var _vk = key_get_vk(_input);
	var _gp = key_get_gp(_input);
	
	return (keyboard_check_released(_vk) || gamepad_button_check_released(0, _gp));
}