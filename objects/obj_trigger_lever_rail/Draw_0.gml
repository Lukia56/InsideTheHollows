angle_to = -45 + line * 90;
angle = lerp(angle, angle_to, 0.1);

draw_sprite_ext(spr_lever_stick, 0, x + dcos(image_angle) * 10, y + dcos(image_angle) * 20, 1, 1, angle + image_angle, c_white, 1);

draw_sprite_ext(spr_lever_root, 0, x, y, 1, 1,image_angle, c_white, 1);