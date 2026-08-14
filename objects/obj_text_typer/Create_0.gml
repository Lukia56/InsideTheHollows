text[0] = "";
array = 0;
array_i = 0;
char = "";
char_i = 1;
char_x = 0;
char_y = 0;
cmd = -1;
pause_time = 0;
pause_cmd = 0;
space_x = 0;
space_y = 0;
break_count = 0;
skip_text = false;
text_speed = 1;
confirmable = false;
skippable = false;
overwrite_alpha = 1;
overwrite_alpha_enable = false;
overwrite_color[0] = c_white;
overwrite_color[1] = c_white;
overwrite_color[2] = c_white;
overwrite_color[3] = c_white;
overwrite_color_enable = false;
inst_list = ds_list_create();

//character vars
alpha = 1;
angle = 0;
color[0] = c_white;
color[1] = c_white;
color[2] = c_white;
color[3] = c_white;
effect = 0;
font = fnt_main;
gui = false;
sprite = -1;
subimg = 0;
xscale = 1;
yscale = 1;

//effect vars
float_power = 3;
float_speed = 5;
shake_power = 0.5;
shake_speed = 1;