inside = (point_distance(x, y, obj_player.x, obj_player.y) <= range);

guide.over = !inside;

if (key_pressed(KEY.CONFIRM) && !instance_exists(obj_dialog_controller) && inside)
{
	var _inst = instance_create_depth(0, 0, 1, obj_dialog_controller);
	_inst.text_id = text_id;
}