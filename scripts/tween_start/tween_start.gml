/// @arg target
/// @arg val_name
/// @arg start
/// @arg end
/// @arg tween
/// @arg ease
/// @arg duration
/// @arg delay*
function tween_start(){
	var _target = argument[0];
	var _val_name = argument[1];
	var _start = argument[2];
	var _end = argument[3];
	var _tween = argument[4];
	var _ease = argument[5];
	var _duration = argument[6];
	var _delay = 0;
	if (argument_count > 7)
	{
		_delay = argument[7];
	}
	
	var _inst = instance_create_depth(0, 0, 0, obj_tween);
	_inst.target = _target;
	_inst.val_name = _val_name;
	_inst.val_start = _start;
	_inst.val_end = _end;
	_inst.tween = _tween;
	_inst.ease = _ease;
	_inst.duration = _duration;
	_inst.delay = _delay;
	
	return _inst;
}