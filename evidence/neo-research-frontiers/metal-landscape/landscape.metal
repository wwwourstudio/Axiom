#include <metal_stdlib>
using namespace metal;
float h21(float2 p){p=fract(p*float2(.1031,.1099));p+=dot(p,p.yx+33.33);return fract((p.x+p.y)*p.x);}
float noise(float2 p){float2 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);return mix(mix(h21(i),h21(i+float2(1,0)),f.x),mix(h21(i+float2(0,1)),h21(i+1.),f.x),f.y);}
float fb(float2 p){float s=0.,a=.52;for(int i=0;i<5;i++){s+=a*noise(p);p=float2x2(float2(1.7,1.15),float2(-1.15,1.7))*p+17.2;a*=.48;}return s;}
float ridge(float2 p){float s=0.,a=.53;for(int i=0;i<5;i++){float n=1.-abs(2.*noise(p)-1.);s+=a*n*n;p=float2x2(float2(1.82,.91),float2(-.91,1.82))*p+float2(7.,19.);a*=.51;}return s;}
float ground(float2 p){
 float r=length(float2(p.x/29.,(p.y-29.)/35.));
 float shore=smoothstep(.78,1.17,r+(.095*(fb(p*.14)-.5)));
 float m=max(smoothstep(50.,86.,p.y),smoothstep(23.,51.,abs(p.x))*smoothstep(4.,25.,p.y));
 float peaks=.59+.41*noise(p*.037+11.);
 float b=-1.3+shore*(2.4+2.3*fb(p*.15));
 return b+m*(3.+peaks*(24.*ridge(p*.066)+16.*fb(p*.041)))+m*1.6*(noise(p*.45)-.5);
}
float tree(float2 p,float base){
 float2 q=p/1.32,c=floor(q);float2 offset=float2(h21(c+14.),h21(c+39.))*.65+.175;
 float r=length(fract(q)-offset)*1.32;float seed=h21(c+7.);
 float belt=smoothstep(.16,1.25,base)*(1.-smoothstep(10.,17.,base))*smoothstep(4.,14.,p.y);
 if(seed>belt*.92)return 0.;
 float ht=1.3+3.4*h21(c+89.),rad=.28+.25*h21(c+27.);
 if(r>rad)return 0.;
 return ht*pow(max(0.,1.-r/rad),.8)*(.82+.18*noise(p*43.));
}
float surface(float2 p){float b=ground(p);return b+tree(p,b);}
float3 sky(float3 d){
 float k=max(0.,d.y);float3 col=mix(float3(.66,.77,.85),float3(.17,.40,.67),pow(k,.53));
 float3 sun=normalize(float3(-.65,.72,.43));float l=max(0.,dot(sun,d));col+=float3(.45,.30,.12)*pow(l,14.)+float3(1.8,1.18,.64)*pow(l,420.);
 if(d.y>.035){float2 p=d.xz/(d.y+.13)*2.6;float cloud=smoothstep(.58,.76,fb(p+float2(12.,9.))+.08*noise(p*6.));col=mix(col,float3(.94,.92,.88),cloud*.88*smoothstep(.035,.18,d.y));}
 return col;
}
float terrainHit(float3 ro,float3 rd,float maxT){
 float t=.035;
 for(int i=0;i<180;i++){float3 p=ro+rd*t;float h=p.y-surface(p.xz);if(h<.025)return t;if(t>maxT)break;t+=clamp(h*.23,.055,max(.35,t*.035));}
 return -1.;
}
float3 normalG(float2 p){float e=.08;return normalize(float3(ground(p-float2(e,0))-ground(p+float2(e,0)),2.*e,ground(p-float2(0,e))-ground(p+float2(0,e))));}
float3 material(float3 p,float3 rd,float t){
 float base=ground(p.xz);float y=p.y-base;float3 n=normalG(p.xz);float3 sun=normalize(float3(-.65,.72,.43));
 float tex=fb(p.xz*3.2),detail=noise(p.xz*23.);
 float3 grass=mix(float3(.12,.20,.08),float3(.31,.36,.15),tex);
 float3 rock=mix(float3(.24,.24,.24),float3(.50,.47,.41),ridge(p.xz*1.5));
 float snow=smoothstep(18.,23.,base+3.*fb(p.xz*.6)-4.*(1.-n.y))*smoothstep(.22,.62,n.y);
 float3 col=mix(grass,rock,smoothstep(.04,.4,1.-n.y)+.35*smoothstep(8.,19.,base));col=mix(col,float3(.84,.88,.89),snow);
 if(y>.14){float2 q=p.xz/1.32;float2 c=floor(q);float2 off=float2(h21(c+14.),h21(c+39.))*.65+.175;
  float2 qd=(fract(q)-off);n=normalize(float3(qd.x,.22,qd.y));float leaf=noise(p.xz*39.+y*8.);col=mix(float3(.027,.065,.033),float3(.115,.19,.075),leaf);}
 else if(base<1.1){col=mix(col,float3(.33,.29,.21),.25*(1.-smoothstep(.0,.8,base)));}
 col*=.80+.30*detail;
 float shade=max(.0,dot(n,sun));float ao=.75+.25*n.y;
 col*=ao*(.43+.95*shade)*float3(1.06,1.03,.94);
 float haze=1.-exp(-t*.0065);return mix(col,float3(.58,.67,.76),haze*.78);
}
float3 trace(float3 ro,float3 rd){
 float wt=rd.y<-.0001?(-ro.y/rd.y):1e5;float3 wp=ro+rd*wt;bool water=wt>0.&&wt<180.&&ground(wp.xz)<-.035;
 float maxT=water?wt:230.;
 float th=terrainHit(ro,rd,maxT);if(th>0.&&th<maxT)return material(ro+rd*th,rd,th);
 if(!water)return sky(rd);
 float2 q=wp.xz;
 float3 wn=normalize(float3(.014*(sin(q.x*4.1+q.y*2.5)+.45*sin(q.x*10.7-q.y*7.2)),1.,.018*(sin(q.y*3.9-q.x*2.8)+.4*cos(q.y*12.1+q.x*7.3))));
 float3 refl=reflect(rd,wn);float rt=terrainHit(wp+float3(0,.055,0),refl,220.);float3 rc=rt>0.?material(wp+float3(0,.055,0)+refl*rt,refl,rt+wt*.35):sky(refl);
 float fresnel=.025+.975*pow(1.-clamp(dot(-rd,wn),0.,1.),4.);
 float depth=clamp(-ground(q),0.,2.6);float3 waterColor=mix(float3(.23,.25,.15),float3(.028,.16,.19),smoothstep(0.,1.6,depth));waterColor*=.91+.16*noise(q*8.5);
 float3 sun=normalize(float3(-.65,.72,.43));float glint=pow(max(0.,dot(refl,sun)),180.);
 return mix(waterColor,rc,clamp(fresnel+.16,0.,1.))+glint*float3(.55,.43,.25);
}
kernel void render(device uchar4* out [[buffer(0)]],device uint* stamp [[buffer(1)]],constant uint2& size [[buffer(2)]],uint2 id [[thread_position_in_grid]]){
 if(any(id>=size))return;float2 uv=(float2(id)+.5)/float2(size);float2 p=(2.*uv-1.)*float2(float(size.x)/float(size.y),-1.);
 float3 ro=float3(0.,2.25,-6.2);float3 look=normalize(float3(0.,.075,1.));float3 right=float3(1,0,0),up=normalize(cross(look,right));
 float3 rd=normalize(look*1.70+right*p.x+up*p.y);
 float3 c=trace(ro,rd);
 c=pow(clamp(c,0.,1.),float3(.85));c*=1.-.13*dot(p*.65,p*.65);c=clamp(c+(h21(float2(id))-.5)/210.,0.,1.);
 uint n=id.y*size.x+id.x;out[n]=uchar4(uchar3(c*255.+.5),255);stamp[n]=n+1;
}
