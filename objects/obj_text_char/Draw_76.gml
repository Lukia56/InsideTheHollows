if (effect = EFF.NONE)
{
	xoff = 0;
	yoff = 0;
}
if (effect = EFF.FLOAT)
{
	xoff = 0;
	yoff = dsin(float_dir) * float_power * yscale;
}
if (effect = EFF.ROTATE)
{
	xoff = dcos(float_dir) * float_power * xscale;
	yoff = dsin(float_dir) * float_power * yscale;
}
if (effect = EFF.SHAKE)
{
	if (shake_time > 0)
	{
		shake_time --;
	}
	else
	{
	xoff = dcos(shake_dir) * shake_power * xscale;
	yoff = dsin(shake_dir) * shake_power * yscale;
	shake_dir = random(360);
	shake_time = shake_speed;
	}
}

float_dir += float_speed;