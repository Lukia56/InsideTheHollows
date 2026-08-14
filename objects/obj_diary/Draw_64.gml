if (movement = 1 && tween_exists(id, "y"))
{
	tween_stop(id, "y");
	y = 180;
}

draw_self();