varying vec2 pos;
varying vec4 col;

uniform vec2 u_pos;

uniform float zz;
uniform float u_str;

void main()
{
	vec2 dis = pos - u_pos;
	float str = 1.0 / (sqrt(dis.x * dis.x + dis.y * dis.y + zz * zz) - zz) * u_str;						
	
    gl_FragColor = col * vec4(vec3(str), 1.0);
}