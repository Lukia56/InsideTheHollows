var i = 0;
repeat (4)
{
	if (layer_exists(bg_layer[i]))
	{
		layer_x(bg_layer[i], camera.x * x_coef[i]);
		layer_y(bg_layer[i], camera.y * y_coef[i])
	}
	i ++;
}