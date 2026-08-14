with (obj_player)
{
	other.x = hook_x_tip;
	other.y = hook_y_tip;
	other.image_angle = point_direction(x, y, hook_x_tip, hook_y_tip);
}
//obj_player.hook_angle - 180

depth = obj_player.depth - 1;