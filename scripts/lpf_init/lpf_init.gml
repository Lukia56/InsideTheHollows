function lpf_init(){
	ef_lpf = audio_effect_create(AudioEffectType.LPF2);
	ef_lpf.cutoff = 20000;
	ef_lpf_to = ef_lpf.cutoff;
	audio_bus_main.effects[0] = ef_lpf;
}