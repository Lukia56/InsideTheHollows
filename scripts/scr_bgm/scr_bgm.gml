function bgm_init(){
	global.bgm_id = -1;
	global.bgm_vol = 1;
}

/// @arg soundid
function bgm_play(){
	var _bgm = argument[0];
	
	if (audio_exists(_bgm))
	{
		bgm_stop();
		global.bgm_id = audio_play_sound(_bgm, 0, true);
		global.bgm_vol = 1;
	}
}

function bgm_pause(){
	var _bgm = global.bgm_id;
	
	if (bgm_is_playing() && !bgm_is_paused())
	{
		audio_pause_sound(_bgm);
	}
}

function bgm_resume(){
	var _bgm = global.bgm_id;
	
	if (bgm_is_playing() && bgm_is_paused())
	{
		audio_resume_sound(_bgm);
	}
}

function bgm_stop(){
	var _bgm = global.bgm_id;
	
	if (bgm_is_playing())
	{
		audio_stop_sound(_bgm);
	}
}

function bgm_is_playing(){
	var _bgm = global.bgm_id;

	return audio_is_playing(_bgm);
}

function bgm_is_paused(){
	var _bgm = global.bgm_id;

	if (bgm_is_playing())
	{
		return audio_is_paused(_bgm);
	}
	else
	{
		return false;
	}
}

/// @arg vol
/// @arg time*
function bgm_set_volume(){
	var _vol = argument[0];
	var _time = 0;
	if (argument_count > 1)
	{
		_time = argument[1];
	}
	
	tween_start(global, "bgm_vol", global.bgm_vol, _vol, 0, 0, _time);
}

function bgm_lpf(){
	var _cutoff = argument[0];
	global.bgm_lpf.cutoff = _cutoff;
}