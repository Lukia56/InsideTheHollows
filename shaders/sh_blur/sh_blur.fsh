varying vec2 v_vTexcoord;
varying vec4 v_vColour;
const int Quality = 8;
const int Directions = 16;
const float Pi = 6.28318530718;//pi * 2
//uniform float rad;

void main()
{
	vec3 size = vec3(640.0,360.0,4.0);
    vec2 radius = size.z/size.xy;
    vec4 Color = texture2D( gm_BaseTexture, v_vTexcoord);
    for( float d=0.0;d<Pi;d+=Pi/float(Directions) )
    {
        for(float i = 1.0/float(Quality); i <= 1.0; i += 1.0/float(Quality))
        {
                Color += texture2D( gm_BaseTexture, v_vTexcoord+vec2(cos(d),sin(d))*radius*i);
        }
    }
    Color /= float(Quality)*float(Directions)+1.0;
    gl_FragColor =  Color *  v_vColour;
}
