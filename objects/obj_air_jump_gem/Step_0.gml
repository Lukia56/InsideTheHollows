if (active && place_meeting(x, y, obj_player))
{
	active = false;
	obj_player.air_jump = true;
	alarm[2] = 90;
	shake_screen(0, 6, 0, 3, 1, 2);
}

if (white > 0) white -= 0.025;