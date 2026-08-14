for (var i = 0; i <= 3; i ++;)
{
	var _comp = flag_get(FLAG_TYPE.STATIC, FLAG_STATIC.STAGE_COMPLETION);
	var _index = (i <= _comp ? 1 : 0);
	draw_sprite_ext(spr_floor_selection, _index, 170 + 100 * i, 240, 2, 2, 0, c_white, 1);
}