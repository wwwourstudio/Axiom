#include <metal_stdlib>
using namespace metal;
inline float value(device const float* a,int x,int y,uint c,uint w,uint h){
  x=clamp(x,0,int(w)-1); y=clamp(y,0,int(h)-1);
  return a[(uint(y)*w+uint(x))*3+c];
}
kernel void diffusion_step(device const float* noisy [[buffer(0)]],
                           device const float* guide [[buffer(1)]],
                           device const float* weights [[buffer(2)]],
                           device float* next [[buffer(3)]],
                           constant float* params [[buffer(4)]],
                           uint gid [[thread_position_in_grid]]){
  uint w=uint(params[0]),h=uint(params[1]),off=uint(params[4]);
  if(gid>=w*h*3) return;
  uint c=gid%3, pix=gid/3; int x=int(pix%w),y=int(pix/w);
  float center=guide[gid];
  float p=weights[off]; uint f=1;
  for(int dy=-1;dy<=1;dy++) for(int dx=-1;dx<=1;dx++)
    p += weights[off+f++]* (value(noisy,x+dx,y+dy,c,w,h)-value(guide,x+dx,y+dy,c,w,h));
  p+=weights[off+f++]*center;
  float g=0;
  for(int dy=-1;dy<=1;dy++) for(int dx=-1;dx<=1;dx++) g+=value(guide,x+dx,y+dy,c,w,h);
  p += weights[off+f++]*(g/9.0f-center);
  for(int dy=-1;dy<=1;dy++) for(int dx=-1;dx<=1;dx++) {
    if(dx!=0 || dy!=0) p+=weights[off+f++]*(value(guide,x+4*dx,y+4*dy,c,w,h)-center);
  }
  float fx=(float(x%4)+0.5f)/4.0f-0.5f,fy=(float(y%4)+0.5f)/4.0f-0.5f;
  float l=value(guide,x-4,y,c,w,h)-center,r=value(guide,x+4,y,c,w,h)-center;
  float u=value(guide,x,y-4,c,w,h)-center,d=value(guide,x,y+4,c,w,h)-center;
  float cross=value(guide,x+4,y+4,c,w,h)-value(guide,x-4,y+4,c,w,h)-value(guide,x+4,y-4,c,w,h)+value(guide,x-4,y-4,c,w,h);
  float corner=value(guide,x+(fx<0?-4:4),y+(fy<0?-4:4),c,w,h)-center;
  float extra[8]={fx,fy,abs(fx)*(fx<0?l:r),abs(fy)*(fy<0?u:d),fx*fx*(l+r),fy*fy*(u+d),fx*fy*cross,abs(fx*fy)*corner};
  for(uint i=0;i<8;i++) p+=weights[off+f++]*extra[i];
  p=clamp(p+center,-1.0f,1.0f);
  float a=params[2], prev=params[3];
  float eps=(noisy[gid]-sqrt(a)*p)/sqrt(max(1.0f-a,1e-8f));
  next[gid]=sqrt(prev)*p+sqrt(max(0.0f,1.0f-prev))*eps;
}
