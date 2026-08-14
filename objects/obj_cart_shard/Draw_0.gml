draw_sprite_ext(spr_cart_shard, subimg, x, y, 1, 1, rotate, c_white, 1);

x += vel_x;
y += vel_y;

vel_y += grav;
rotate += rot_spd;