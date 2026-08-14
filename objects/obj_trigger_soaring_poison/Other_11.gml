if (instance_exists(obj_poison_soaring))
{
	tween_start(obj_poison_soaring, "y", obj_poison_soaring.y, bbox_bottom + 2000, TWEEN.QUAD, EASE.OUT, 60);
	obj_poison_soaring.soaring = true;
}