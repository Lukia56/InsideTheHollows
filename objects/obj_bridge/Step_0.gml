if (place_meeting(x + 1, y, obj_block))
{
	rcorner = true;
}
if (place_meeting(x - 1, y, obj_block))
{
	lcorner = true;
}

event_inherited();