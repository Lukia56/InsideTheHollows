explosion = !explosion;

if (explosion)
{
	tween_start(id, "image_yscale", image_yscale, length/20, 0, 0, 60);
	alarm[0] = explo_duration;
}
else
{
	tween_start(id, "image_yscale", image_yscale, 1, 0, 0, 60);
	alarm[0] = pause_duration;
}