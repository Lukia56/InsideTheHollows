if (play)
{
	if (array_length(action) > 0)
	{
		if (!action[0].update())
		{
			array_delete(action, 0, 1);
		}
	}
	else
	{
		instance_destroy();
	}
}