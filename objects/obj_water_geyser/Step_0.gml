event_inherited();

if (explosion)
{
	if (place_meeting(x, y, obj_player))
	{
		with (obj_player)
		{
			if (vel_y > -7) vel_y -= 0.6;
		}
	}
	
}
else enabled = false;

visible = true;