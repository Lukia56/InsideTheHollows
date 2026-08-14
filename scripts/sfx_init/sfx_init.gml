function sfx_init(){
	global.sfx_id = ds_map_create();
	
	sfx_set_index(sfx.air_jump, snd_air_jump0, snd_air_jump1, snd_air_jump2);
}