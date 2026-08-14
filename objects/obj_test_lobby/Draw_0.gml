draw_text(10, 10, "test room lobby");
draw_text(10, 30, "1 to gameplay");
draw_text(10, 50, "2 to text test");
draw_text(10, 70, "3 to transion test");
draw_text(10, 90, "4 to menu");
draw_text(10, 110, "5 to cart level");
draw_text(10, 130, "f2 - restart app\nc - confirm");

if (keyboard_check_pressed(ord("1"))) room_goto(rm_level_test0);
if (keyboard_check_pressed(ord("2"))) room_goto(rm_test_text);
if (keyboard_check_pressed(ord("3"))) room_goto(rm_test_transion);
if (keyboard_check_pressed(ord("4"))) room_goto(rm_menu);
if (keyboard_check_pressed(ord("5"))) room_goto(rm_level_cart);