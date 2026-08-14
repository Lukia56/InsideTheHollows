x = obj_player.x;
y = obj_player.y;

//death
if (place_meeting(x, y, obj_death_block) && !trigger)
{
	obj_player.moveable_death = false;
	obj_player.visible = false;
	camera.target = noone;
	
	flag_set(FLAG_TYPE.TEMP, FLAG_TEMP.DEATH, flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.DEATH) + 1);
	trans_start(room);
	
	trigger = true;
	
	//audio_play_sound(snd_death, 0, 0);
}

debug_visible();