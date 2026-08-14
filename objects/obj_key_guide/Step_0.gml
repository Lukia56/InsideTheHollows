if (over)
{
	if (alpha > 0) alpha -= 0.1;
}
else if (alpha < 1) alpha += 0.1;

siner ++;

yoff = -abs(dsin(siner * 2) * 5);