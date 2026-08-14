if (!instance_exists(target)) target = noone;

if (shake_x > 0)
{
	if (shake_x_time > 0) shake_x_time --;
	else
	{
		shake_x_time = shake_x_duration;
		shake_x_pos = random_range(-shake_x, shake_x);
		shake_x -= shake_x_decrease;
	}
}
else
{
	shake_x_time = 0;
	shake_x_pos = 0;
}
if (shake_y > 0)
{
	if (shake_y_time > 0) shake_y_time --;
	else
	{
		shake_y_time = shake_y_duration;
		shake_y_pos = random_range(-shake_y, shake_y);
		shake_y -= shake_y_decrease;
	}
}
else
{
	shake_y_time = 0;
	shake_y_pos = 0;
}

if (target != noone)
{
	event_user(0);
	
	x = lerp(x, x_to, 0.1);
	y = lerp(y, y_to, 0.1);
}

var _zoom = zoom - 1;
camera_set_view_pos(view_camera[0], round(x + shake_x_pos) - (width * _zoom)/2, round(y + shake_y_pos) - (height * _zoom)/2);
camera_set_view_angle(view_camera[0], angle);
camera_set_view_size(view_camera[0], (width/xscale) * zoom, (height/yscale) * zoom);

if (global.debug_mode)
{
	var _wheel = mouse_wheel_down() - mouse_wheel_up();
	zoom += _wheel * 0.1;
	
	if (mouse_check_button(mb_middle)) zoom = 1;
}