var _can_move = (moveable && moveable_cart && moveable_cutscene && moveable_death && moveable_dialog && moveable_goal);

var _walk = 0;
if (_can_move) _walk = (key_held(KEY.RIGHT) - key_held(KEY.LEFT)) * move_spd;

if (ignore_timer > 0)
{
	ignore_timer --;
}

//get ground and jump buffer
if (on_ground != block_place_enabled(x, y + 3) && vel_y = 0) jump_buffer_timer = jump_buffer_time;
on_ground = block_place_enabled(x, y + 3);

//get wall
{
if (!on_wall && block_place_enabled(x + sign(_walk) * 2, y))
{
	on_wall = true;
}

if (on_wall && on_ground)
{
	on_wall = false;
}
if !(block_place_enabled(x + 1, y) || block_place_enabled(x - 1, y))
{
	on_wall = false;
}

if (on_wall && sign(_walk) != 0)
{
	wall_cancel_time ++;
}
if (wall_cancel_time > 50)
{
	on_wall = false;
	wall_cancel_time = 0;
}
}

//get in water
{
water_deep = -1;
with (obj_water_body)
{
	if (point_in_rectangle(other.x, other.y, bbox_left, bbox_top + 2, bbox_right, bbox_bottom))
	{
		other.water_deep = other.y - bbox_top;
	}
}
if (water_deep >= 0)
{
	in_water = true;
	on_wall = false;
}
else in_water = false;

if (water_deep > 40 && vel_y < 0)
{
	was_in_water = true;
}
if (!in_water) was_in_water = false;
}

//movement
	//x force
	if (!on_wall)
	{
		var _temp_accel = accel;
		
		var _inst = instance_place(x, y + 1, obj_block);
		if (instance_exists(_inst) && block_place_enabled(x, y + 1))
		{
			fric_ground = FRIC_NORMAL;
			if (_inst.material = MATERIAL.ICE) fric_ground = FRIC_ICE;
			if (in_water) fric_ground = FRIC_WATER;
		}
		
		if (fric_ground = FRIC_NORMAL) _temp_accel *= FRIC_NORMAL;
		if (fric_ground = FRIC_ICE) _temp_accel *= FRIC_ICE;
		if (fric_ground = FRIC_WATER) _temp_accel *= FRIC_WATER;
		
		if (ignore_timer <= 0)
		{
			if (vel_x < _walk)
			{
				vel_x += accel;
				vel_x = min(vel_x, _walk);
			}
			else
			{
				vel_x -= accel;
				vel_x = max(vel_x, _walk);
			}
			if (in_water) vel_x = clamp(vel_x, -1.5, 1.5);
		}
	}
if (_can_move)
{
	//y force
	if (jump_buffer_timer > 0) jump_buffer_timer --;
	jump_buffer = (jump_buffer_timer > 0 && !on_ground);
	
	if (jumpable)
	{
		if (key_pressed(KEY.JUMP) && !in_water && !grappling)
		{
			if (on_ground || jump_buffer)
			{
				vel_y = -jump_force;
				jump_buffer_timer = 0;
				jumping = true;
				water_jump = false;
				xscale = 0.5;
			
				instance_create_depth(x, y, depth, obj_pt_ground_smoke);
			}
			else
			if (!on_ground && !on_wall && air_jump)
			{
				vel_y = -air_jump_force;
				jumping = true;
				air_jump = false;
				water_jump = true;
				trail_time = 30;
				xscale = 0.5;
				sfx_play_sound(sfx.air_jump);
				shake_screen(0, 6, 0, 2, 1, 2);
				instance_create_depth(x, y, depth, obj_pt_air_jump_controller);
			}
		}
		if (key_pressed(KEY.JUMP) && in_water)
		{
			if (water_deep >= 20)
			{
				vel_y -= 1;
				vel_y = max(vel_y, -3);
			}
			else
			{
				vel_y = -jump_force;
			}
		
			jumping = true;
			water_jump = true;
		}
	
		if (key_pressed(KEY.JUMP) && on_wall)
		{
			if (block_place_enabled(x + 1, y))
			{
				vel_x = -vel_x_max;
			}
			if (block_place_enabled(x - 1, y))
			{
				vel_x = vel_x_max;
			}
			vel_y = -walljump_yforce;
			jumping = true;
			ignore_timer = 15;
			on_wall = false;
			water_jump = false;
		}
	}
	if (!key_held(KEY.JUMP) && jumping && vel_y < -1 && !water_jump)
	{
		vel_y = -1;
		jumping = false;
		ignore_timer = 0;
	}

	if (was_in_water && water_deep < 40)
	{
		var _water = instance_position(x, y, obj_water_body);
		if (instance_exists(_water) && !jumping)
		{
			if (y > _water.bbox_top + 14)
			{
				vel_y -= 0.1;
			}
			y = max(y, _water.bbox_top + 14);
			
			if (y = _water.bbox_top + 14) vel_y = 0;
		}
	}
	
	//grapple
	if (!in_water)
	{
		if (grappling)
		{
			hook_angle_vel += -0.2 * dcos(hook_angle);
			hook_angle += hook_angle_vel;
			hook_angle_vel *= 0.99;
		
			hook_x = grapple_x_point + lengthdir_x(hook_dist, hook_angle);
			hook_y = grapple_y_point + lengthdir_y(hook_dist, hook_angle);
		
			vel_x = floor(hook_x - x);
			vel_y = hook_y - y;
		
			if (key_pressed(KEY.JUMP))
			{
				vel_y = -jump_force;
				jumping = true;
				grapple_cancel();
			}
		
			if (on_ground)
			{
				grapple_cancel()
			}
		}
	}
	
	var _grapple_target = instance_nearest(x, y, obj_hook_block);
	if (instance_exists(_grapple_target))
	{
		if (key_pressed(KEY.GRAPPLE))
		{
			if (!grappling)
			{
				if (grapple_cd_timer <= 0 && point_distance(x, y, _grapple_target.x + 10, _grapple_target.y + 10) < grapple_max_dist)
				{
					grapple_start(_grapple_target);
				}
			}
			else
			{
				grapple_cancel();
			}
		}
		
		if (grapple_cd_timer > 0) grapple_cd_timer --;
	}
}
else _walk = 0;

if (!on_ground)
	{
		if (on_wall)
		{
			vel_y = min(0.5, vel_y + grav);
		}
		else
		{
			if (!in_water) vel_y += grav;
			else vel_y += grav * 0.15;
		}
	}

//minecart
var _inst = collision_rectangle(x - 20, y - 10, x + 20, y + 20, obj_cart, false, true);
if (_inst != noone)
{
	moveable_cart = false;
	_inst.stopped = false;
}
if (instance_exists(_inst) && !moveable_cart)
{
	x = _inst.x;
	y = _inst.y - 2;
	image_angle = _inst.angle;
	vel_y = 0;
}

//friction
{
/*fric_ground = FRIC_NORMAL;
fric_air = 0.95

var _inst = instance_place(x, y + 1, obj_block);
if (instance_exists(_inst) && block_place_enabled(x, y + 1))
{
	if (_inst.material = MATERIAL.ICE) fric_ground = FRIC_ICE;
}
if (in_water)
{
	fric_ground = FRIC_WATER;
	fric_air = FRIC_WATER;
	//if (water_deep > 20) vel_y *= fric_ground;
}

if (ignore_timer <= 0)
{
	if (on_ground) vel_x *= fric_ground;
	
	else vel_x *= fric_air;
}*/
}

//clamp
if (!in_water) vel_y = min(vel_y, vel_y_max) + boost_vel_y;
else vel_y = min(vel_y, vel_y_max_water);

//set respawn position
if (on_ground && place_meeting(x, y, obj_checkpoint))
{
	flag_set(FLAG_TYPE.STATIC, FLAG_STATIC.RESPAWN_X, x);
	flag_set(FLAG_TYPE.STATIC, FLAG_STATIC.RESPAWN_Y, y);
	flag_set(FLAG_TYPE.STATIC, FLAG_STATIC.RESPAWN_ACTIVE, true);
}

//animation
if (auto_anim_enable)
{
	if (_walk != 0 && !on_wall)
	{
		anim_dir = sign(_walk);
	}
	if (!moveable_cart) anim_dir = 1;

	if (in_water)
	{
		anim_stat = ANIM_STAT.SWIM;
	}
	else
	if (!moveable_cart)
	{
		anim_stat = ANIM_STAT.RIDE;
	}
	else
	if (on_wall)
	{
		anim_stat = ANIM_STAT.WALL;
	}
	else
	if (vel_y > 0 && !block_place_enabled(x, y + 3))
	{
		anim_stat = ANIM_STAT.FALL;
	}
	else
	if (vel_y < 0)
	{
		anim_stat = ANIM_STAT.JUMP;
	}
	else
	if (vel_x = 0 && vel_y > 0 && block_place_enabled(x, y + 3))
	{
		anim_stat = ANIM_STAT.LAND;
		yscale = 0.5;
		
		instance_create_depth(x, y, 0, obj_pt_ground_smoke);
	}
	else
	if (_walk = 0 && (anim_stat != ANIM_STAT.LAND || anim_stat = ANIM_STAT.LAND && anim_subimg = 5))
	{
		anim_stat = ANIM_STAT.IDLE;
	}
	else
	if (_walk != 0)
	{
		anim_stat = ANIM_STAT.RUN;
	}
}

//particle
{
if (vel_y > 0 && block_place_enabled(x, y + vel_y))
{
	instance_create_depth(x, y, 0, obj_pt_ground_smoke);
}

if (smoke_time > 0) smoke_time --;

if (_walk != 0 && smoke_time <= 0 && on_ground)
{
	smoke_time = 18;
	//var _smoke = instance_create_depth(x, y, depth, obj_run_smoke);
	//_smoke.image_xscale = anim_dir;
	
}

if (bubble_time > 0) bubble_time --;

if (in_water && bubble_time <= 0)
{
	bubble_time = 120;
	instance_create_depth(x, y - 17, depth - 1, obj_mini_bubble);
}
}

//collision
{
var _check = 0;
var _subpixel = 0.5;

//x collision
if (block_place_enabled(x + vel_x, y))
{
	if (!block_place_enabled(x + vel_x, y - abs(vel_x) - 1))
	{
		while (block_place_enabled(x + vel_x, y))
		{
			y -= _subpixel;
		}
	}
	else
	{
		if (!block_place_enabled(x + vel_x, y + abs(vel_x) + 1))
		{
			while (block_place_enabled(x + vel_x, y))
			{
				y += _subpixel;
			}
		}
		else
		{
			_check = _subpixel * sign(vel_x);
			while (!block_place_enabled(x + _check, y))
			{
				x += _check;
			}
			vel_x = 0;
		}
	}
}
//slope move down
if (vel_y >= 0 && !block_place_enabled(x + vel_x, y + 1) && block_place_enabled(x + vel_x, y + abs(vel_x) + 1))
{
	while (!block_place_enabled(x + vel_x, y + _subpixel))
	{
		y += _subpixel;
	}
}
x += vel_x;

//y collision
if (vel_y < 0)
{
	if (block_place_enabled(x, y + vel_y))
	{
		if (!block_place_enabled(x - abs(vel_y) - 6, y + vel_y))
		{
			while (block_place_enabled(x, y + vel_y))
			{
				x -= 1;
			}
		}
		else
		if (!block_place_enabled(x + abs(vel_y) + 6, y + vel_y))
		{
			while (block_place_enabled(x, y + vel_y))
			{
				x += 1;
			}
		}
		else
		{
			_check = _subpixel * sign(vel_y);
			while (!block_place_enabled(x, y + _check))
			{
				y += _check;
			}
			vel_y = 0;
		}
	}
}
if (vel_y >= 0)
{
	if (block_place_enabled(x, y + vel_y))
	{
		_check = _subpixel * sign(vel_y);
		while (!block_place_enabled(x, y + _check))
		{
			y += _check;
		}
		vel_y = 0;
	}
}
y += vel_y;
}

xscale = lerp(xscale, 1, 0.1);
yscale = lerp(yscale, 1, 0.1);