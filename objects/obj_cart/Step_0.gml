if (!stopped)
{
	var _walk = move_spd;
}
else
{
	var _walk = 0;
}

//get ground
on_ground = place_meeting(x, y + 3, obj_block);

if (!stopped)
{
	//x force
	vel_x += _walk;

	//y force
	if (key_pressed(KEY.JUMP) && on_ground && jumpable)
	{
		vel_y = -jump_force;
		jumping = true;
	}
	if (!key_held(KEY.JUMP) && jumping && vel_y < -1)
	{
		vel_y = -1;
		jumping = false;
	}
	
	//particle
	if (on_ground) instance_create_depth(x - 10, y, depth, obj_pt_cart);
}
if (!on_ground)
{
	vel_y += grav;
}

if (place_meeting(x, y, obj_spring)) vel_y = -jump_force * 1.5;

//friction
vel_x *= fric;

vel_x = clamp(vel_x, -vel_x_max, vel_x_max);
vel_y = min(vel_y, vel_y_max);

//collidion
{
var _check = 0;
var _subpixel = 0.5;

//x collision
var _temp_vel = 0.1 * sign(vel_x);
repeat (vel_x * 10)
{
	if (place_meeting(x + _temp_vel, y, obj_block))
	{
		if (!place_meeting(x + _temp_vel, y - abs(_temp_vel) - 1, obj_block))
		{
			while (place_meeting(x + _temp_vel, y, obj_block))
			{
				y -= _subpixel;
				if (_temp_vel > 0)
				{
					angle = 45;
				}
				else
				{
					angle = -45
				}
			}
		}
		else
		{
			if (!place_meeting(x + _temp_vel, y + abs(_temp_vel) + 1, obj_block))
			{
				while (place_meeting(x + _temp_vel, y, obj_block))
				{
					y += _subpixel;
				}
			}
			else
			{
				_check = _subpixel * sign(_temp_vel);
				while (!place_meeting(x + _check, y, obj_block))
				{
					x += _check;
				}
				vel_x = 0;
			}
		}
	}

	//slope move down
	if (vel_y >= 0 && !place_meeting(x + _temp_vel, y + 1, obj_block) && place_meeting(x + _temp_vel, y + abs(_temp_vel) + 1, obj_block))
	{
		while (!place_meeting(x + _temp_vel, y + _subpixel, obj_block))
		{
			y += _subpixel;
			if (_temp_vel > 0)
			{
				angle = -45;
			}
			else
			{
				angle = 45;
			}
		}
	}
	
	_temp_vel += 0.1 * sign(vel_x);
}

x += vel_x;

//y collision
var _temp_vel = 0.1 * sign(vel_y);
repeat (vel_y * 10)
{
	if (_temp_vel < 0)
	{
		if (place_meeting(x, y + _temp_vel, obj_block))
		{
			if (_walk = 0 && !place_meeting(x - abs(_temp_vel) - 1, y + _temp_vel, obj_block))
			{
				while (place_meeting(x, y + _temp_vel, obj_block))
				{
					x -= 1;
				}
			}
			else
			if (_walk = 0 && !place_meeting(x + abs(_temp_vel) + 1, y + _temp_vel, obj_block))
			{
				while (place_meeting(x, y + _temp_vel, obj_block))
				{
					x += 1;
				}
			}
			else
			{
				_check = _subpixel * sign(_temp_vel);
				while (!place_meeting(x, y + _check, obj_block))
				{
					y += _check;
				}
				_temp_vel = 0;
			}
		}
	}
	if (_temp_vel >= 0)
	{
		if (place_meeting(x, y + _temp_vel, obj_block))
		{
			_check = _subpixel * sign(_temp_vel);
			while (!place_meeting(x, y + _check, obj_block))
			{
				y += _check;
			}
			vel_y = 0;
		}
	}
	_temp_vel += 0.1 * sign(vel_y);
}
y += vel_y;
}

if (place_meeting(x, y, obj_rail_stopper))
{
	vel_x = 0;
	stopped = true;
	
	with (obj_player)
	{
		moveable_cart = true;
		vel_x = 10;
		vel_y = -5;
	}
	
	instance_destroy();
}

//angle
if (!on_ground)
{
	angle = lerp(angle, 15, 0.05);
}
if (place_meeting(x, y + 1, obj_rail))
{
	angle = 0;
}

depth = obj_player.depth - 1;