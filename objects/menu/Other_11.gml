tween_stop(str_start);
tween_stop(str_settings);
tween_stop(str_quit);

if (choice = 0)
{
	tween_start(str_start, "x", str_start.x, 40, TWEEN.BACK, EASE.OUT, 15);
}
else
{
	tween_start(str_start, "x", str_start.x, 30, TWEEN.BACK, EASE.OUT, 15);
}

if (choice = 1)
{
	tween_start(str_settings, "x", str_settings.x, 40, TWEEN.BACK, EASE.OUT, 15);
}
else
{
	tween_start(str_settings, "x", str_settings.x, 30, TWEEN.BACK, EASE.OUT, 15);
}

if (choice = 2)
{
	tween_start(str_quit, "x", str_quit.x, 40, TWEEN.BACK, EASE.OUT, 15);
}
else
{
	tween_start(str_quit, "x", str_quit.x, 30, TWEEN.BACK, EASE.OUT, 15);
}