/// @arg id
function sfx_play_sound(){
	var _id = argument[0];
	var _sfx = sfx_get_index(_id);
	
	audio_play_sound(_sfx, false, false);
}