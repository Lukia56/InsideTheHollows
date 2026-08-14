draw_sprite(spr_rail_branch, 0, x, y);

alpha = abs(dsin(siner * 2));
siner ++;

draw_set_alpha(alpha);
draw_sprite(spr_rail_branch, inst_lever.line + 1, x, y);
draw_set_alpha(1);