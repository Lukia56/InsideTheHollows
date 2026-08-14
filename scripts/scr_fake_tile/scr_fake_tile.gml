function fake_tiles_set_alpha(){
	var _uniform = shader_get_uniform(sh_alpha, "alpha");
	var _alpha = flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.FAKETILE_ALPHA);
	
	shader_set(sh_alpha);
	shader_set_uniform_f(_uniform, _alpha);
}

function fake_tiles_reset_alpha(){
	if (shader_current() != -1) shader_reset();
}