var _off_x = -16;
repeat 32
{
	instance_create_depth(x + _off_x, y, depth, obj_pt_air_jump);
	_off_x ++;
}

instance_destroy();