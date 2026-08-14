if (active)
{
	gpu_set_blendmode_ext(bm_one, bm_zero);
	draw_surface_stretched(application_surface, 0, 0, app_w, app_h);
	gpu_set_blendmode(bm_normal);
}