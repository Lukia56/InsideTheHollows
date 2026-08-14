var _change_x = x - xprevious;
var _change_y = y - yprevious;

if (place_meeting(x - _change_x, y - _change_y - 1, obj_player))
{
	with (obj_player)
	{
		var _check = 0;
		var _subpixel = 0.5;

		//x collision
		if (block_place_enabled(x + _change_x, y))
		{
			if (!block_place_enabled(x + _change_x, y - abs(_change_x) - 1))
			{
				while (block_place_enabled(x + _change_x, y))
				{
					y -= _subpixel;
				}
			}
			else
			{
				if (!block_place_enabled(x + _change_x, y + abs(_change_x) + 1))
				{
					while (block_place_enabled(x + _change_x, y))
					{
						y += _subpixel;
					}
				}
				else
				{
					_check = _subpixel * sign(_change_x);
					while (!block_place_enabled(x + _check, y))
					{
						x += _check;
					}
					_change_x = 0;
				}
			}
		}
		//slope move down
		if (_change_y >= 0 && !block_place_enabled(x + _change_x, y + 1) && block_place_enabled(x + _change_x, y + abs(_change_x) + 1))
		{
			while (!block_place_enabled(x + _change_x, y + _subpixel))
			{
				y += _subpixel;
			}
		}
		x += _change_x;

		//y collision
		if (_change_y < 0)
		{
			if (block_place_enabled(x, y + _change_y))
			{
				if (_walk = 0 && !block_place_enabled(x - abs(_change_y) - 1, y + _change_y))
				{
					while (block_place_enabled(x, y + _change_y))
					{
						x -= 1;
					}
				}
				else
				if (_walk = 0 && !block_place_enabled(x + abs(_change_y) + 1, y + _change_y))
				{
					while (block_place_enabled(x, y + _change_y))
					{
						x += 1;
					}
				}
				else
				{
					_check = _subpixel * sign(_change_y);
					while (!block_place_enabled(x, y + _check))
					{
						y += _check;
					}
					_change_y = 0;
				}
			}
		}
		if (_change_y >= 0)
		{
			if (block_place_enabled(x, y + _change_y))
			{
				_check = _subpixel * sign(_change_y);
				while (!block_place_enabled(x, y + _check))
				{
					y += _check;
				}
				_change_y = 0;
			}
		}
		y += _change_y;
	}
}

debug_visible();