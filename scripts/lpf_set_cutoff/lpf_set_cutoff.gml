/// @arg freq
function lpf_set_cutoff(){
	var _freq = argument[0];
	game.ef_lpf_to = _freq;
}