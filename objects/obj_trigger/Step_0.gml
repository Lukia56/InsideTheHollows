if (place_meeting(x, y, obj_player) && !triggered)
{
	event_user(0);
	triggered = true;
}
if (!place_meeting(x, y, obj_player) && triggered)
{
	event_user(1);
	triggered = false;
}

debug_visible();