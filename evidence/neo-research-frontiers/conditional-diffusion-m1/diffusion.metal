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
  float p=weights[off]; uint f=1;
  for(int dy=-1;dy<=1;dy++) for(int dx=-1;dx<=1;dx++)
    p += weights[off+f++]*value(noisy,x+dx,y+dy,c,w,h);
  p+=weights[off+10]*guide[gid];
  float g=0;
  for(int dy=-1;dy<=1;dy++) for(int dx=-1;dx<=1;dx++) g+=value(guide,x+dx,y+dy,c,w,h);
  p += weights[off+11]*(g/9.0f);
  p=clamp(p,-1.0f,1.0f);
  float a=params[2], prev=params[3];
  float eps=(noisy[gid]-sqrt(a)*p)/sqrt(max(1.0f-a,1e-8f));
  next[gid]=sqrt(prev)*p+sqrt(max(0.0f,1.0f-prev))*eps;
}
