VARYING vec3 normal;
void MAIN()
{
    FRAGCOLOR = vec4(abs(normal),1);
}