/// @arg target
function grapple_start(){
	var _grapple_target = argument[0];
	grappling = true;
	grapple_cd_timer = grapple_cd;
	grapple_x_point = _grapple_target.x + 10;
	grapple_y_point = _grapple_target.y;

	hook_x_tip = x;
	hook_y_tip = y;
	hook_angle = point_direction(grapple_x_point, grapple_y_point, x, y);
	hook_angle_vel = 0;
	hook_dist = point_distance(grapple_x_point, grapple_y_point, x, y);
	
	instance_create_depth(x, y, depth, obj_grappling_hook);
	
	tween_stop(id, "hook_x_tip");
	tween_stop(id, "hook_y_tip");
	tween_start(id, "hook_x_tip", x, other.grapple_x_point, 0, 0, grapple_freeze_time);
	tween_start(id, "hook_y_tip", y, other.grapple_y_point, 0, 0, grapple_freeze_time);
}

function grapple_cancel(){
	grappling = false;
	instance_destroy(obj_grappling_hook);
}