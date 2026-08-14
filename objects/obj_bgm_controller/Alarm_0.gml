if (audio_exists(bgm))
{
	if (!bgm_is_playing())
	{
		bgm_play(bgm);
	}
}