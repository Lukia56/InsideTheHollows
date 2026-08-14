//draw grapple wire
draw_set_color(c_white);
if (grappling) draw_line(x, bbox_top, hook_x_tip, hook_y_tip);

//animation vars and draw player
var _sprite = -1;
var _coef = abs(x - xprevious) / 3;

anim_duration = 6;
anim_loop = true;

if (anim_stat != anim_pre_stat)
{
	anim_subimg = 0;
}

switch anim_stat
{
	case ANIM_STAT.IDLE:
		_sprite = spr_player_idle;
	break;
	
	case ANIM_STAT.RUN:
		_sprite = spr_player_run;
		anim_duration = 6;//6 / (_coef > 0 ? _coef : 1);
	break;
	
	case ANIM_STAT.JUMP:
		_sprite = spr_player_jump;
		anim_loop = false;
	break;
	
	case ANIM_STAT.FALL:
		_sprite = spr_player_fall;
		anim_loop = false;
	break;
	
	case ANIM_STAT.LAND:
		_sprite = spr_player_land;
		anim_duration = 3;
	break;
	 
	case ANIM_STAT.RIDE:
		_sprite = spr_player_ride;
		anim_duration = 3;
	break;
	
	case ANIM_STAT.SWIM:
		_sprite = spr_player_swim;
		if (key_held(KEY.RIGHT) - key_held(KEY.LEFT) != 0) anim_duration = 3 / (_coef > 0 ? _coef : 1);
	break;
	
	case ANIM_STAT.WALL:
		_sprite = spr_player_wall;
	break;
}

if (anim_time > 0)
{
	anim_time --;
}
else
{
	anim_time = anim_duration;
	anim_subimg ++;
	if (!anim_loop && anim_subimg > sprite_get_number(_sprite) - 1)
	{
		anim_subimg = sprite_get_number(_sprite) - 1;
	}
}
anim_pre_stat = anim_stat;

draw_sprite_ext(_sprite, anim_subimg, round(x), round(y), anim_dir * xscale, yscale, image_angle, c_white, 1);

//draw overlay
if (air_jump)
{
	shader_set(sh_simple);
		var _u_col = shader_get_uniform(sh_simple, "col");
		shader_set_uniform_f(_u_col, 1.0, 0.0, 1.0, 0.25 + abs(dsin(get_timer()*0.00025) * 0.25));
		draw_sprite_ext(_sprite, anim_subimg, x, round(y), anim_dir * xscale, yscale, image_angle, c_white, 1);
	shader_reset();
}

//draw trail
if (trail_time > 0)
{
	trail_time --;
	instance_create_depth(x, y, depth, obj_pt_player_trail,
	{
		sprite_index : _sprite,
		image_index : anim_subimg,
		image_xscale : anim_dir * xscale,
		image_yscale : yscale,
		image_angle : image_angle
	});
}

if (global.debug_mode)
{
	draw_self();

	//draw_rectangle(x - 20, y - 10, x + 20, y + 20, true);
}