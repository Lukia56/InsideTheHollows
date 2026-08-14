function set_quad(_vb, _x1, _y1, _x2, _y2)
{
	vertex_position_3d(_vb, _x1, _y1, 0);
	vertex_position_3d(_vb, _x1, _y1, 1);
	vertex_position_3d(_vb, _x2, _y2, 0);
	
	vertex_position_3d(_vb, _x1, _y1, 1);
	vertex_position_3d(_vb, _x2, _y2, 0);
	vertex_position_3d(_vb, _x2, _y2, 1);
}

if (active)
{
	vertex_begin(vb, vf);
	with (obj_block)
	{
		if (object_index = obj_block)
		{
			set_quad(other.vb, x, y, x + sprite_width, y + sprite_height);
			set_quad(other.vb, x + sprite_width, y, x, y + sprite_height);
		}
		if (object_index = obj_slope)
		{
			set_quad(other.vb, x, y, x + sprite_width, y + sprite_height);
			set_quad(other.vb, x, y + sprite_height, mid_x, mid_y);
		}
	}
	vertex_end(vb);
}