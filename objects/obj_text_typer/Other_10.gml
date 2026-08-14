var _inst = instance_create_depth(x + char_x, y + char_y, depth, obj_text_char);
_inst.char = char;
_inst.alpha = alpha;
_inst.angle = angle;
_inst.color[0] = color[0];
_inst.color[1] = color[1];
_inst.color[2] = color[2];
_inst.color[3] = color[3];
_inst.font = font;
_inst.xscale = xscale;
_inst.yscale = yscale;
_inst.effect = effect;
_inst.gui = gui;
_inst.sprite = sprite;
_inst.subimg = subimg;
_inst.float_dir = char_i * 16;
_inst.float_power = float_power;
_inst.float_speed = float_speed;
_inst.shake_power = shake_power;
_inst.shake_speed = shake_speed;

ds_list_add(inst_list, _inst);

draw_set_font(font);
char_x += (((sprite_exists(sprite) ? sprite_get_width(sprite) : string_width(char)) + space_x) * xscale) * dsin(angle + 90);
char_y += ((string_width(char) + space_x) * xscale) * dcos(angle + 90);