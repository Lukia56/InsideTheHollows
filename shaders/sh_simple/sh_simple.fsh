varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec4 col;

void main()
{
	vec4 texColor = texture2D( gm_BaseTexture, v_vTexcoord );
    gl_FragColor = col * vec4(vec3(1.0), texColor.a);
}