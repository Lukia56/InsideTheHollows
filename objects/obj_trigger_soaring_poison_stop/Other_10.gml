if (instance_exists(obj_poison_soaring))
{
	tween_start(obj_poison_soaring, "y", obj_poison_soaring.y, bbox_bottom + 2020, TWEEN.QUAD, EASE.OUT, 60);
	obj_poison_soaring.soaring = false;
}