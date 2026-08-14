x = xx + dsin(time * 2) * 3;
y -= 0.5;

time ++;
if (time > 60) image_index = 1;
if (time > 120 || !instance_place(x, y - 5, obj_water_body)) instance_destroy();