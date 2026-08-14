/// @desc カメラの端を設定
if (target != noone)
{
	var _zone = instance_position(target.x, target.y - 1, obj_camera_zone);
	
	x_to = target.x - width/(xscale * 2);
	y_to = target.y - height/(yscale * 2);
	
	if (_zone)
	{
		x_max = _zone.x + (width * _zone.image_xscale) - width;
		x_min = _zone.x;
		y_max = _zone.y + (height * _zone.image_yscale) - height;
		y_min = _zone.y;
	}
	else
	{
		if (target = obj_player)
		{
			x_max = room_width - width;
			x_min = 0;
			y_max = room_height - height;
			y_min = 0;
		}
	}
	
	if (x_to > x_max)
		x_to = x_max;
	if (x_to < x_min)
		x_to = x_min;
	
	if (y_to > y_max)
		y_to = y_max;
	if (y_to < y_min)
		y_to = y_min;
}