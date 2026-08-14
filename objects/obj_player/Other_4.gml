if (flag_get(FLAG_TYPE.STATIC, FLAG_STATIC.RESPAWN_ACTIVE) = true)
{
	x = flag_get(FLAG_TYPE.STATIC, FLAG_STATIC.RESPAWN_X);
	y = flag_get(FLAG_TYPE.STATIC, FLAG_STATIC.RESPAWN_Y);
}

camera.x = 0;
camera.y = 0;
camera.target = id;

instance_create_depth(x, y, depth - 1, obj_player_hitbox);
instance_create_depth(x, y, 0, obj_player_light);
instance_create_depth(0, 0, 0, obj_gameplay_ui);