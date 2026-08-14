timer --;

if (timer = 0) instance_create_depth(x, y, depth, obj_ice_cube);

if (timer < 0) timer = duration;