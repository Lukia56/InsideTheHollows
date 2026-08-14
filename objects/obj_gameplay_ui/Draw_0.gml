draw_set_font(fnt_main);
draw_set_color(c_white);

//draw_sprite(spr_icon_crystal, 0, camera.x + 10, camera.y + 10);
//draw_text(camera.x + 30, camera.y + 15, "x1");

var _time = flag_get(FLAG_TYPE.TEMP, FLAG_TEMP.TIME)/60;
var _minute = floor(_time/60);
var _second = _time mod 60;
draw_text_color(camera.x + 500, camera.y + 10, "TIMER " + string(_minute) + ":" + (_second < 10 ? "0" : "") + string(_second), c_white, c_white, c_white, c_white, 1);