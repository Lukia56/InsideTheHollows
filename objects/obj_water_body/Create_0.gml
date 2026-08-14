image_alpha = 0.5
transparencyBufferHeight = 10
spring_count = ceil(sprite_width / 5)
springs[spring_count] = 0
springs_vel[spring_count] = 0
spring_delta_l[spring_count] = 0
spring_delta_r[spring_count] = 0
k = 0.035
d = 0.025
spread = 0.25
water_surf = -1
resize_surf = -1

u_pixelh = shader_get_uniform(sh_wave, "pixelH");
u_pixelw = shader_get_uniform(sh_wave, "pixelW");
u_springcount = shader_get_uniform(sh_wave, "springCount");
u_springs = shader_get_uniform(sh_wave, "springs");
u_time = shader_get_uniform(sh_wave, "time");