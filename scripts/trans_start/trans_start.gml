/// @arg target_room
/// @arg type*
function trans_start(){
	var _target_room = argument[0];
	var _type = 0;
	if (argument_count > 1){
		_type = argument[1];
	}
	
	var _inst = obj_transition;
	_inst.state = TRANS.IN;
	_inst.subimg = 0;
	_inst.target_room = _target_room;
	_inst.alarm[0] = 65;
}