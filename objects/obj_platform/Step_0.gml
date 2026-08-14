if (bbox_top > obj_player.y)
{
	enabled = true;
}
if (bbox_top + 1 <= obj_player.y)
{
	enabled = false;
}

event_inherited();