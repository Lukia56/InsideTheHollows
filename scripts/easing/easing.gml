/// @arg ease
/// @arg mode
/// @arg time
function easing(){
	var _ease = argument[0];
	var _mode = argument[1];
	
	var r = 0; // return
	var t = argument[2]; // time
	var b = 0; // begin
	var c = 1; // change
	var d = 1; // duration
	
	switch _ease
	{
		case TWEEN.LINEAR:
			r = c * t/d + b;
		break;
		
		case TWEEN.SINE:
			switch _mode
			{
				case EASE.IN:
					r = c * (1 - cos(t/d * (pi/2))) + b;
				break;
				case EASE.OUT:
					r = c * sin(t/d * (pi/2)) + b;
				break;
				case EASE.IN_OUT:
					r = c * 0.5 * (1 - cos(pi * t/d)) + b;
				break;
			}
		break;
		
		case TWEEN.QUAD:
			switch _mode
			{
				case EASE.IN:
					t /= d;
					r = c * t * t + b;
				break;
				case EASE.OUT:
					t /= d;
					r = -c * t * (t - 2) + b;
				break;
				case EASE.IN_OUT:
					t /= d * 0.5;
					if (t < 1){
						r = c * 0.5 * t * t + b;
					}
					else
					{
						r = c * -0.5 * (--t * (t - 2) - 1) + b;
					}
				break;
			}
		break;
		
		case TWEEN.CUBIC:
			switch _mode
			{
				case EASE.IN:
					r = c * power(t/d, 3) + b;
				break;
				case EASE.OUT:
					r = c * (power(t/d - 1, 3) + 1) + b;
				break;
				case EASE.IN_OUT:
					t /= d * 0.5;
					if (t < 1){
						r = c * 0.5 * power(t, 3) + b;
					}
					else
					{
						r = c * 0.5 * (power(t - 2, 3) + 2) + b;
					}
				break;
			}
		break;
		
		case TWEEN.QUART:
			switch _mode
			{
				case EASE.IN:
					r = c * power(t/d, 4) + b;
				break;
				case EASE.OUT:
					r = -c * (power(t/d - 1, 4) - 1) + b;
				break;
				case EASE.IN_OUT:
					t /= d * 0.5;
					if (t < 1){
						r = c * 0.5 * power(t, 4) + b;
					}
					else
					{
						r = c * -0.5 *(power(t - 2, 4) - 2) + b;
					}
				break;
			}
		break;
		
		case TWEEN.QUINT:
			switch _mode
			{
				case EASE.IN:
					t /= d;
					r = c * power(t, 5) + b;
				break;
				case EASE.OUT:
					t = t/d - 1;
					r = c * (power(t, 5) + 1) + b;
				break;
				case EASE.IN_OUT:
					t /= d/2;
					if (t < 1){
						r = c/2 * power(t, 5) + b;
					}
					else
					{
						t -= 2;
						r = c/2 * (power(t, 5) + 2) + b;
					}
				break;
			}
		break;
		
		case TWEEN.EXPO:
			switch _mode
			{
				case EASE.IN:
					r = c * power(2, 10 * (t/d - 1)) + b;
				break;
				case EASE.OUT:
					r = c * (-power(2, -10 * t/d) + 1) + b;
				break;
				case EASE.IN_OUT:
					t /= d * 0.5;
					if (t < 1){
						r = c * 0.5 * power(2, 10 * --t) + b;
					}
					else
					{
						r = c * 0.5 * (-power(2, -10 * --t) + 2) + b;
					}
				break;
			}
		break;
		
		case TWEEN.CIRC:
			switch _mode
			{
				case EASE.IN:
					t /= d;
					r = c * (1 - sqrt(1 - t * t)) + b;
				break;
				case EASE.OUT:
					t = t/d - 1;
					r = c * sqrt(1 - t * t) + b;
				break;
				case EASE.IN_OUT:
					t /= d * 0.5;
					if (t < 1){
						r = c * 0.5 * (1 - sqrt(1 - t * t)) + b;
					}
					else
					{
						t -= 2;
						r = c * 0.5 * (sqrt(1 - t * t) + 1) + b;
					}
				break;
			}
		break;
		
		case TWEEN.BACK:
			var s = 1.70158;
			switch _mode
			{
				case EASE.IN:
					t /= d;
					r = c * t * t * ((s + 1) * t - s) + b;
				break;
				case EASE.OUT:
					t = t/d - 1;
					r = c * (t * t * ((s + 1) * t + s) + 1) + b;
				break;
				case EASE.IN_OUT:
					t = t/d * 2;
					s *= 1.525
					if (t < 1){
						r = c * 0.5 * (t * t * ((s + 1) * t - s)) + b;
					}
					else 
					{
						t -= 2;
						r = c * 0.5 * (t * t * ((s + 1) * t + s) + 2) + b;
					}
				break;
			}
		break;
		
		case TWEEN.ELASTIC:
			var s = 1.70158;
			var p = 0;
			var a = c;
			switch _mode
			{
				case EASE.IN:
					if (t = 0 || a = 0){
						r = b;
					}
					t /= d;
					if (t = 1){
						r = b + c;
					}
					if (p = 0){
						p = d * 0.3;
					}
					if (a < abs(c)){
						a = c;
						s = p * 0.25;
					}
					else
					{
						s = p/(2 * pi) * arcsin(c/a);
					}
					r = -(a * power(2, 10 * (--t)) * sin((t * d - s) * (2 * pi)/p)) + b;
				break;
				case EASE.OUT:
					if (t = 0 || a = 0)
					{
						r = b;
					}
					t /= d;
					if (t = 1)
					{
						r = b + c;
					}
					if (p = 0)
					{
						p = d * 0.3;
					}
					if (a < abs(c))
					{
						a = c;
						s = p * 0.25;
					}
					else
					{
						s = p/(2 * pi) * arcsin(c/a);
					}
					r = a * power(2, -10 * t) * sin((t * d - s) * (2 * pi)/p)+ c + b;
				break;
				case EASE.IN_OUT:
					if (t = 0 || a = 0)
					{
						r = b;
					}
					t /= d * 0.5;
					if (t = 2)
					{
						r = b + c;
					}
					if (p = 0)
					{
						p = d * (0.3 * 1.5);
					}
					if (a < abs(c))
					{
						a = c;
						s = p * 0.25;
					}
					else
					{
						s = p/(2 * pi) * arcsin(c/a);
					}
					if (t < 1)
					{
						
						r = -0.5 * (a * power(2, 10 * (--t)) * sin((t * d - s) * (2 * pi)/p)) + b;
					}
					else
					{
						r = a * power(2, -10 * (--t)) * sin((t * d - s) * (2 * pi)/p) * 0.5 + c + b;
					}
				break;
			}
		break;
		
		case TWEEN.BOUNCE:
			switch _mode
			{
				case EASE.IN:
					t = d - t;
					t /= d;
					if (t < 1/2.75)
					{
						r = c * 7.5625 * t * t;
					}
					else
					if (t < 2/2.75)
					{
						t -= 1.5/2.75;
						r = c * (7.5625 * t * t + 0.75);
					}
					else
					if (t < 2.5/2.75)
					{
						t -= 2.25/2.75;
						r = c * (7.5625 * t * t + 0.9375);
					}
					else
					{
						t -= 2.625/2.75;
						r = c * (7.5625 * t * t + 0.984375);
					}
					r = c - r + b;
				break;
				case EASE.OUT:
					t /= d;
					if (t < 1/2.75)
					{
						r = c * 7.5625 * t * t + b;
					}
					else
					if (t < 2/2.75)
					{
						t -= 1.5/2.75;
						r = c * (7.5625 * t * t + 0.75) + b;
					}
					else
					if (t < 2.5/2.75)
					{
						t -= 2.25/2.75;
						r = c * (7.5625 * t * t + 0.9375) + b;
					}
					else
					{
						t -= 2.625/2.75;
						r = c * (7.5625 * t * t + 0.984375) + b;
					}
				break;
				case EASE.IN_OUT:
					if (t < d * 0.5)
					{
						var _ease_in = true;
						t *= 2;
						b = 0;
					}
					else
					{
						var _ease_in = false;
						t = t * 2 - d;
						b = 0;
					}
					
					t /= d;
					if (t < 1/2.75)
					{
						r = c * 7.5625 * t * t + b;
					}
					else
					if (t < 2/2.75)
					{
						t -= 1.5/2.75;
						r = c * (7.5625 * t * t + 0.75) + b;
					}
					else
					if (t < 2.5/2.75)
					{
						t -= 2.25/2.75;
						r = c * (7.5625 * t * t + 0.9375) + b;
					}
					else
					{
						t -= 2.625/2.75;
						r = c * (7.5625 * t * t + 0.984375) + b;
					}
					
					if (_ease_in)	r = (r * 0.5 + b);
					else			r = (r * 0.5 + c * 0.5 + b)
				break;
			}
		break;
	}
	
	return r;
}