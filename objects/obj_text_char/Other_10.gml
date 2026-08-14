if (font_exists(font))
{
	draw_set_font(font);
	draw_text_transformed_color(x + xoff, y + yoff, char, xscale, yscale, angle, color[0], color[1], color[2], color[3], alpha);
}

if (sprite_exists(sprite))
{
	draw_sprite_ext(sprite, subimg, x + xoff, y + yoff, xscale, yscale, angle, color[0], alpha);
}