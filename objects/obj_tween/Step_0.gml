if (instance_exists(target) || target = global)
{
	if (delay <= 0)
	{
		if (duration > time)
		{
			time ++;
			var _value = val_start + (val_end - val_start) * easing(tween, ease, time/duration);
			if (target = global)
			{
				variable_global_set(val_name, _value);
			}
			else
			{
				variable_instance_set(target, val_name, _value);
			}
		}
		else
		{
			var _value = val_end;
			if (target = global)
			{
				variable_global_set(val_name, _value);
			}
			else
			{
				variable_instance_set(target, val_name, _value);
			}
			instance_destroy();
		}
	}
	else
	{
		delay --;
	}
}
else
{
	instance_destroy();
}