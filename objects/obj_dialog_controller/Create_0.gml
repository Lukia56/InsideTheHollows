text_id = -1;
_inst = noone;

writing = false;
destroy = false;

xscale = 0;
yscale = 0;

alarm[0] = 30;

tween_start(id, "xscale", 0, 512, TWEEN.QUAD, EASE.IN_OUT, 30);
tween_start(id, "yscale", 0, 105, TWEEN.QUAD, EASE.IN_OUT, 30);

if (instance_exists(obj_player)) obj_player.moveable_dialog = false;