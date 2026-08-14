function cutscene_create() {
	var _inst = instance_create_depth(0, 0, 0, obj_cutscene);
	
	return _inst;
}

/// @arg id
/// @arg action
function cutscene_custom() {
	var _id = argument[0];
	var _action = argument[1];
	
	array_push(_id.action, _action);
}

/// @arg id
function cutscene_play() {
	var _id = argument[0];
	
	if (instance_exists(_id))
	{
		_id.play = true;
	}
}

/// @arg id
function cutscene_stop() {
	var _id = argument[0];
	
	if (instance_exists(_id)) _id.play = false;
}

/// @arg id
function cutscene_end() {
	var _id = argument[0];
	
	instance_destroy(_id);
}

// functions

/// @arg id
/// @arg frames
function cutscene_pause() {
	var _id = argument[0];
	var _frames = argument[1];
	
	cutscene_custom(_id, {
		frames : _frames,
		update : function() {
			if (frames <= 0)
			{
				return false;
			}
			else
			{
				frames --;
				return true;
			} 
		}
	});
}

/// @arg id
/// @arg inst
/// @arg var_name
/// @arg val
function cutscene_instance_set_var() {
	var _id = argument[0];
	var _inst = argument[1];
	var _var_name = argument[2];
	var _value = argument[3];
	
	cutscene_custom(_id, {
		_id : _id,
		_inst : _inst,
		_var_name : _var_name,
		_value : _value,
		update : function() {
			variable_instance_set(_inst, _var_name, _value);
			return false;
		}
	});
}

/// @arg id
/// @arg inst
/// @arg move
/// @arg amount
function cutscene_move() {
	var _id = argument[0];
	var _inst = argument[1];
	var _move = argument[2];
	var _amt = argument[3];
	
	cutscene_custom(_id, {
		_id : _id,
		_inst : _inst,
		_move : _move,
		_amt : _amt,
		update : function() {
			if (_amt <= 0)
			{
				return false;
			}
			else
			{
				_inst.x += _move;
				_amt --;
				return true;
			}
		}
	});
}