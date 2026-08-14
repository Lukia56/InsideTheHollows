if (global.debug_mode)
{
	draw_set_alpha(0.5);
	draw_rectangle_color(0, 0, 150, 120, c_black, c_black, c_black, c_black, false);
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_font(fnt_main);
	draw_text(5, 5, "Player Vars");
	draw_text(5, 25, "vel_x = " + string(vel_x));
	draw_text(5, 45, "vel_y = " + string(vel_y));
	draw_text(5, 65, "on_ground = " + string(on_ground));
	draw_text(5, 85, "on_wall = " + string(on_wall));
	
	draw_text(5, 105, "water_deep = " + string(water_deep));
}