instance_create_depth(x, y + random_range(-3, 3), depth, obj_pt_vapor);
instance_create_depth(x + (sprite_width * 0.5) + (random_range(-3, 3)), y + random_range(-3, 3), depth, obj_pt_vapor);
instance_create_depth(x + (sprite_width), y + random_range(-3, 3), depth, obj_pt_vapor);
if (explosion)
{
	instance_create_depth(x, bbox_top + 5 + random_range(-3, 3), depth, obj_pt_vapor);
	instance_create_depth(x + (sprite_width * 0.5) + (random_range(-3, 3)), bbox_top + 5 + random_range(-3, 3), depth, obj_pt_vapor);
	instance_create_depth(x + (sprite_width), bbox_top + 5 + random_range(-3, 3), depth, obj_pt_vapor);
}
alarm[1] = 5;