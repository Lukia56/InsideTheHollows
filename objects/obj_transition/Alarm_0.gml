state = TRANS.OUT;
subimg = 0;
if (target_room != -1 && room_exists(target_room))
{
	room_goto(target_room);
}