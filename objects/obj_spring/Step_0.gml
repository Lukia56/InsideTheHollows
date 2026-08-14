if (place_meeting(x, y, obj_player)) {
	amp = 0.5;
	siner = 0;
	obj_player.vel_y = -7.5;
	}

scale = 1 + sin(siner) * -amp;

siner += 0.5;
if (amp > 0) {
	amp -= 0.01;
	}

image_yscale = scale;