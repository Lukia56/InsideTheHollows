if (state = TRANS.IN)
{
	for (var i = 0; i < room_width div 40; i ++;)
	{
		for (var j = 0; j < room_height div 40; j ++;)
		{
			var _fix = subimg - i * 2;
			if (_fix < 0)
			{
				_fix = 0;
			}
			if (_fix > sprite_get_number(spr_transion) - 1)
			{
				_fix = sprite_get_number(spr_transion) - 1;
			}
			draw_sprite_ext(spr_transion, _fix, i * 55 - 57, j * 55 + 1, 4, 4, 45, c_white, 1);
		}
	}
	if (time > 0)
	{
		time --;
	}
	else
	{
		subimg += img_speed;
		time = time_speed;
	}
}
else
if (state = TRANS.OUT)
{
	for (var i = 0; i < room_width div 40; i ++;)
	{
		for (var j = 0; j < room_height div 40; j ++;)
		{
			var _fix = subimg + i * 2 + sprite_get_number(spr_transion);
			if (_fix < 0)
			{
				_fix = 0;
			}
			if (_fix > sprite_get_number(spr_transion) - 1)
			{
				_fix = sprite_get_number(spr_transion) - 1;
			}
			draw_sprite_ext(spr_transion, _fix, i * 55 - 57, j * 55 + 1, 4, 4, 45, c_white, 1);
		}
	}
	if (time > 0)
	{
		time --;
	}
	else
	{
		subimg -= img_speed;
		time = time_speed;
	}
}