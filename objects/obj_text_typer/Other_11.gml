draw_set_font(font);
char_x = 0;
char_y = 0;

repeat (break_count + 1)
{
	char_x += ((string_height(" ") + space_y) * yscale) * dsin(angle);
	char_y += ((string_height(" ") + space_y) * yscale) * dcos(angle);
}

break_count ++;