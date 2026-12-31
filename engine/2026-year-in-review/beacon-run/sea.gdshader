shader_type spatial;
render_mode unshaded, cull_disabled;
varying vec3 world;
uniform vec3 sea_tint : source_color = vec3(0.04,0.35,0.52);
uniform float tick = 0.0;
void vertex(){
    world=(MODEL_MATRIX * vec4(VERTEX,1.)).xyz;
}
float rand(vec2 a) {
    vec3 p=fract(vec3(a.xyx)*vec3(.1031,.1030,.0973));
    p+=dot(p,p.yzx+33.33);
    return fract((p.x+p.y)*p.z);
}
void fragment(){
    vec2 q=world.xz;
    vec2 p=vec2(dot(q,vec2(.86,-.51)),dot(q,vec2(.51,.86)));
    float spread=length(q*vec2(1.,1.06))+.16*sin(q.x*3.+q.y*2.)+.15*sin(q.y*4.);
    float shoal=1.0-smoothstep(5.,11.,spread+.28*sin(tick*.9+spread*5.));
    float t=tick*.65;
    float swell=sin(p.x*1.4+p.y*4.7+t)+.48*cos(p.y*7.1+p.x*.7+t*2.);
    vec3 c=mix(sea_tint,vec3(.025,.65,.65),shoal*.83);
    c=mix(c,vec3(.018,.10,.22),smoothstep(4.,25.,spread)*.66);
    c*=1.+.038*swell;
    float foam=smoothstep(.8,1.,sin(spread*11.-t*3.+swell*.42))*(1.-smoothstep(4.4,6.1,spread));
    c=mix(c,vec3(.65,1.,.95),foam*.54);
    for(int i=0;i<2;i++){
        vec2 v=p*vec2(1.6,5.6)+float(i)*9.31;
        v.x+=.12*sin(v.y*.8+t);
        vec2 k=floor(v);
        float a=rand(k);
        vec2 u=fract(v)-.5;
        u.y+=.12*sin(t*2.+a*25.);
        float flash=pow(max(0.,sin(t*1.6+a*61.)),4.);
        float g=1.-smoothstep(.24,.33,abs(u.x)+abs(u.y)*1.35);
        c+=step(.78,a)*g*(.055+flash*.52)*vec3(.88,1.,1.);
    }
    ALBEDO=c;
}
