if (!instance_exists(_inst) && writing && !destroy)
{
	destroy = true;
	alarm[1] = 30;
	
	tween_start(id, "xscale", 512, 0, TWEEN.QUAD, EASE.IN_OUT, 30);
	tween_start(id, "yscale", 105, 0, TWEEN.QUAD, EASE.IN_OUT, 30);
}