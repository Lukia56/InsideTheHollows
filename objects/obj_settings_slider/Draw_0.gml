draw_sprite(spr_settings_slider, 0, x, y);

/*var _vol = 0;
switch target
{
	case 0:
		_vol = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.MASTER_VOL);
	break;
	case 1:
		_vol = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.BGM_VOL);
	break;
	case 2:
		_vol = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.ENV_VOL);
	break;
	case 3:
		_vol = flag_get(FLAG_TYPE.SETTINGS, FLAG_SETTINGS.SE_VOL);
	break;
}*/

var i = flag_get(FLAG_TYPE.SETTINGS, target);

draw_sprite(spr_settings_slider_point, 0, x + i * 200 - 4, y - 4);
draw_sprite_ext(spr_settings_slider_point, 0, x + target_init * 200 - 4, y - 4, 1, 1, 0, c_white, 0.5);