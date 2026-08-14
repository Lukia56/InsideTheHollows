sprite_index = spr_hitbox_player;

vel_x = 0;
vel_y = 0;
boost_vel_x = 0;
boost_vel_y = 0;

vel_x_max = 3;
vel_y_max = 5;
vel_y_max_water = 1;

accel = 0.5;

move_spd = 3;

//jump vars
jump_force = 5;
jumping = false;
jumpable = true;

walljump_yforce = 5;
wall_cancel_time = 0;

water_jump = false;
air_jump = false;
air_jump_force = 7.25;

ignore_timer = 0;

jump_buffer = true;
jump_buffer_time = 8;
jump_buffer_timer = 0;

grav = 0.25;

//grapple vars
grappling = false;
grapplable = true;

grapple_cd = 60;
grapple_cd_timer = 0;

grapple_max_dist = 200;

grapple_x_point = 0;
grapple_y_point = 0;

grapple_freeze_time = 10;

hook_x = 0;
hook_y = 0;
hook_x_tip = 0;
hook_y_tip = 0;
hook_angle = 0;
hook_angle_vel = 0;
hook_dist = 0;

//disc vars
on_ground = false;
on_wall = false;
in_water = false;
was_in_water = false;
water_deep = -1;

fric_ground = 0.85;
fric_air = 0.95;

moveable = true;
moveable_cart = true;
moveable_cutscene = true;
moveable_death = true;
moveable_dialog = true;
moveable_goal = true;

//anim vars
smoke_time = -1;
bubble_time = -1;
trail_time = -1;

xscale = 1;
yscale = 1;

anim_stat = ANIM_STAT.IDLE;
anim_pre_stat = -1;
anim_subimg = 0;
anim_loop = true;
anim_time = 0;
anim_duration = 6;
anim_dir = 1;
auto_anim_enable = true;