var _scale = image_yscale;
if (explosion)
{
	_scale = lerp(_scale, 6, 0.1);
		
	if (place_meeting(x, y, obj_player))
	{
		with (obj_player)
		{
			if (vel_y > 0) vel_y -= 0.6;
			
			if (vel_y <= 0 && vel_y > -5) vel_y -= 0.7;
			
			if (vel_y <= -5) vel_y -= 0.5;
		}
	}
}
else _scale = lerp(_scale, 0, 0.1);

image_yscale = _scale;