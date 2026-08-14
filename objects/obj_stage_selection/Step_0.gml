if (key_pressed(KEY.RIGHT))
{
	choice ++;
}
if (key_pressed(KEY.LEFT))
{
	choice --;
}
if (choice < 0) choice = 0;
var _comp = flag_get(FLAG_TYPE.STATIC, FLAG_STATIC.STAGE_COMPLETION);
if (choice > _comp) choice = _comp;
if (choice > 3) choice = 3;

if (key_pressed(KEY.CONFIRM))
{
	if (choice = 0)
	{
		trans_start(rm_level_ruins);
		event_user(0);
	}
	if (choice = 1)
	{
		trans_start(rm_level_water);
		event_user(0);
	}
	if (choice = 2)
	{
		trans_start(rm_level_cart);
		event_user(0);
	}
	if (choice = 3)
	{
		trans_start(rm_level_dark);
		event_user(0);
	}
}
if (key_pressed(KEY.CANCEL))
{
	trans_start(rm_menu);
}