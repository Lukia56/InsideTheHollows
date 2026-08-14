/// @desc Reactive
if (refill)
{
	active = true;
	white = 1;
	repeat 10
	{
		instance_create_depth(x + 10, y + 10, depth - 1, obj_pt_shine);
	}
}