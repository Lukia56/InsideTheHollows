draw_set_alpha(bind_desc_alpha * 0.5);
//draw_rectangle_color(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
draw_sprite(spr_settings_bg, 0, 0, 0);
if (screen = 20 || screen = 201) draw_sprite_ext(spr_settings_bind_desc, 0, 0, 0, 2, 2, 0, c_white, bind_desc_alpha);
if (screen = 21 || screen = 211) draw_sprite_ext(spr_settings_bind_desc, 1, 0, 0, 2, 2, 0, c_white, bind_desc_alpha);
draw_set_alpha(1);

/*draw_text(0, 0, "choice" + string(choice));
draw_text(0, 20, "screen" + string(screen));