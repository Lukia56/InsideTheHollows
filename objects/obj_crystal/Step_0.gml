if (place_meeting(x, y, obj_player) && !trigger)
{
	flag_set(FLAG_TYPE.TEMP, FLAG_TEMP.COLLECTABLE, flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.COLLECTABLE) + 1);
	alarm[0] = 20;
	trigger = true;
}

if (trigger)
{
	white += 0.05;
}

y = yy + dsin(siner * 2);

siner ++;

highlight_timer --;

if (highlight_timer <= 0)
{
	highlight_timer = 5;
	highlight_subimg ++;
	if (highlight_subimg mod 7 = 0) highlight_timer = 60;
}