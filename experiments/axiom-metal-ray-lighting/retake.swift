import Metal
import Foundation
import Darwin
import simd
let size=80, frames=8, pixels=size*size
guard let device=MTLCreateSystemDefaultDevice(), let queue=device.makeCommandQueue() else {fatalError("No Metal device")}
let shader="""
#include <metal_stdlib>
using namespace metal;
constant float eps=0.002f;
struct Hit {float t; int mat; float3 n; float3 p;};
float sphere(float3 o,float3 d) {
 float3 q=o-float3(0,0,-3); float b=dot(q,d),c=dot(q,q)-1.f,disc=b*b-c;
 if(disc<0.f) return -1.f;
 float root=sqrt(disc); float near=-b-root, far=-b+root;
 return near>eps?near:(far>eps?far:-1.f);
}
Hit intersectScene(float3 o,float3 d) {
 float t=sphere(o,d); int m=t>0?1:0;
 if(d.y<-.000001f) {float g=(-1.1f-o.y)/d.y;if(g>eps&&(m==0||g<t)){t=g;m=2;}}
 float3 p=o+d*max(t,0.f);
 return Hit{m==0?-1.f:t,m,m==1?normalize(p-float3(0,0,-3)):float3(0,1,0),p};
}
float3 base(int m){return m==1?float3(.85f,.3f,.18f):float3(.33f,.52f,.7f);}
float3 sky(float3 d){return mix(float3(.09f,.13f,.2f),float3(.35f,.51f,.76f),clamp(d.y*.5f+.5f,0.f,1.f));}
float visibility(Hit h,float3 light) {
 if(dot(h.n,light-h.p)<=0.f) return 0.f; // no incident direct light on backface
 float3 shifted=h.p+h.n*eps;
 float3 q=light-shifted;float limit=length(q);
 Hit s=intersectScene(shifted,q/limit);
 return s.mat!=0&&s.t<limit-eps?0.f:1.f;
}
float3 shade(Hit h,float3 light,float vis) {
 return base(h.mat)*(.18f+.82f*max(0.f,dot(h.n,normalize(light-h.p)))*vis);
}
kernel void lightTrace(device float4 *color [[buffer(0)]],device float4 *meta [[buffer(1)]],constant uint &frame [[buffer(2)]],uint2 p [[thread_position_in_grid]]) {
 if(p.x>=80||p.y>=80)return;
 float x=(float(p.x)+.5f-40.f)/40.f,y=(40.f-float(p.y)-.5f)/40.f;
 float3 o=float3(0,.2f,0),d=normalize(float3(x*.8f,y*.8f,-1));
 float3 light=frame<4?float3(-2.3f+float(frame)*1.5f,3.2f,-1.4f):float3(2.f-float(frame-4)*1.3f,2.1f,-4.2f+float(frame-4)*.5f);
 Hit h=intersectScene(o,d);
 float v=-1.f, reflected=-1.f;float3 c=sky(d);
 if(h.mat!=0){v=visibility(h,light);c=shade(h,light,v);}
 if(h.mat==1){
  float3 rd=reflect(d,h.n);Hit r=intersectScene(h.p+h.n*eps,rd);
  reflected=float(r.mat);
  float3 rc=r.mat==0?sky(rd):shade(r,light,visibility(r,light));
  c=mix(c,rc,.28f);
 }
 uint i=p.y*80+p.x;
 color[i]=float4(c,1.f);meta[i]=float4(h.t,float(h.mat),v,reflected);
}
"""
let setupStart=CFAbsoluteTimeGetCurrent()
let options=MTLCompileOptions()
if #available(macOS 15.0, *) {options.mathMode = .safe } else {options.fastMathEnabled=false}
let lib=try device.makeLibrary(source:shader,options:options)
let pipe=try device.makeComputePipelineState(function:lib.makeFunction(name:"lightTrace")!)
let colors=device.makeBuffer(length:pixels*16,options:.storageModeShared)!
let metas=device.makeBuffer(length:pixels*16,options:.storageModeShared)!
let setupMs=(CFAbsoluteTimeGetCurrent()-setupStart)*1000
typealias V=SIMD3<Double>
let origin=V(0,0.2,0), center=V(0,0,-3), eps=0.002
func unit(_ a:V)->V {a/sqrt(simd_dot(a,a))}
struct H {let t:Double;let mat:Int;let n:V;let p:V}
func hit(_ o:V,_ d:V)->H{
 // General quadratic independently computed in Double, including ray norm.
 let q=o-center,a=simd_dot(d,d),b=2*simd_dot(q,d),cc=simd_dot(q,q)-1,delta=b*b-4*a*cc
 var t=Double.infinity,m=0
 if delta>=0 {let r=sqrt(delta);let roots=[(-b-r)/(2*a),(-b+r)/(2*a)];if let best=roots.filter({$0>eps}).min(){t=best;m=1}}
 if d.y < -0.000001 {let g=(-1.1-o.y)/d.y;if g>eps && g<t {t=g;m=2}}
 if m==0{return H(t:-1,mat:0,n:V(0,1,0),p:o)}
 let p=o+t*d
 return H(t:t,mat:m,n:m==1 ? unit(p-center):V(0,1,0),p:p)
}
func sky(_ d:V)->V {let z=max(0,min(1,d.y*0.5+0.5));return (1-z)*V(0.09,0.13,0.2)+z*V(0.35,0.51,0.76)}
func visible(_ h:H,_ light:V)->Double{
 if simd_dot(h.n,light-h.p)<=0 {return 0}
 let shifted=h.p+eps*h.n,q=light-shifted,len=sqrt(simd_dot(q,q))
 let s=hit(shifted,q/len);return s.mat != 0 && s.t<len-eps ? 0 : 1
}
func shade(_ h:H,_ light:V,_ vis:Double)->V{
 let base=h.mat==1 ? V(0.85,0.3,0.18):V(0.33,0.52,0.7)
 return base*(0.18+0.82*max(0,simd_dot(h.n,unit(light-h.p)))*vis)
}
var primaryHits=0,shadowed=0,lit=0,frontFaceOccluded=0,backFaces=0,reflectedHits=0,reflectedSky=0,matMismatch=0,shadowMismatch=0,reflectionMismatch=0,depthMismatch=0,colorMismatch=0,invalid=0
var maxDepth=0.0,maxColor=0.0,gpuMs=0.0,waitMs=0.0,cpuMs=0.0
let begin=CFAbsoluteTimeGetCurrent()
for frame in 0..<frames {
 var f=UInt32(frame)
 let start=CFAbsoluteTimeGetCurrent(),cb=queue.makeCommandBuffer()!,enc=cb.makeComputeCommandEncoder()!
 enc.setComputePipelineState(pipe);enc.setBuffer(colors,offset:0,index:0);enc.setBuffer(metas,offset:0,index:1);enc.setBytes(&f,length:4,index:2)
 enc.dispatchThreads(MTLSize(width:size,height:size,depth:1),threadsPerThreadgroup:MTLSize(width:8,height:8,depth:1))
 enc.endEncoding();cb.commit();cb.waitUntilCompleted()
 guard cb.status == .completed else {fatalError("GPU failed \(String(describing:cb.error))")}
 waitMs+=(CFAbsoluteTimeGetCurrent()-start)*1000;gpuMs+=(cb.gpuEndTime-cb.gpuStartTime)*1000
 let s=CFAbsoluteTimeGetCurrent(),actual=colors.contents().bindMemory(to:SIMD4<Float>.self,capacity:pixels),metadata=metas.contents().bindMemory(to:SIMD4<Float>.self,capacity:pixels)
 let light=frame<4 ? V(-2.3+Double(frame)*1.5,3.2,-1.4):V(2-Double(frame-4)*1.3,2.1,-4.2+Double(frame-4)*0.5)
 for py in 0..<size { for px in 0..<size {
   let i=py*size+px,x=(Double(px)+0.5-40)/40,y=(40-Double(py)-0.5)/40,d=unit(V(x*0.8,y*0.8,-1))
   let h=hit(origin,d);var vis = -1.0, reflected = -1,c=sky(d)
   if h.mat != 0 {primaryHits+=1;vis=visible(h,light);if vis==0{shadowed+=1;if simd_dot(h.n,light-h.p)>0 {frontFaceOccluded+=1}else{backFaces+=1}}else{lit+=1};c=shade(h,light,vis)}
   if h.mat==1{
      let rd=d-2*simd_dot(d,h.n)*h.n,r=hit(h.p+eps*h.n,rd)
      reflected=r.mat;if r.mat==0{reflectedSky+=1}else{reflectedHits+=1}
      let rc=r.mat==0 ? sky(rd):shade(r,light,visible(r,light));c=0.72*c+0.28*rc
   }
   let m=metadata[i],g=actual[i]
   if ![m.x,m.y,m.z,m.w,g.x,g.y,g.z,g.w].allSatisfy({$0.isFinite}) {invalid+=1;continue}
   if Int(m.y) != h.mat {matMismatch+=1}
   if Double(m.z) != vis {shadowMismatch+=1}
   if Int(m.w) != reflected {reflectionMismatch+=1}
   if h.mat != 0 {let e=abs(Double(m.x)-h.t);maxDepth=max(maxDepth,e);if e>0.002*max(1,abs(h.t)){depthMismatch+=1}}
   let error=max(abs(Double(g.x)-c.x),max(abs(Double(g.y)-c.y),abs(Double(g.z)-c.z)))
   maxColor=max(maxColor,error);if error>0.001 || g.w != 1 {colorMismatch+=1}
 } }
 cpuMs+=(CFAbsoluteTimeGetCurrent()-s)*1000
}
let wall=(CFAbsoluteTimeGetCurrent()-begin)*1000
let fail=matMismatch+shadowMismatch+reflectionMismatch+depthMismatch+colorMismatch+invalid
let result:[String:Any]=["device":device.name,"frames":frames,"pixels":pixels*frames,"primaryHits":primaryHits,"shadowedOrBackfaceHits":shadowed,"frontFaceOccluded":frontFaceOccluded,"backFaces":backFaces,"litHits":lit,"reflectedGeometryHits":reflectedHits,"reflectedSkyHits":reflectedSky,"materialMismatch":matMismatch,"shadowMismatch":shadowMismatch,"reflectionMismatch":reflectionMismatch,"depthMismatch":depthMismatch,"colorMismatch":colorMismatch,"nonfinite":invalid,"maxAbsDepthError":maxDepth,"maxAbsColorError":maxColor,"gpuReportedMs":gpuMs,"submitWaitMs":waitMs,"cpuReadbackCheckMs":cpuMs,"totalWallMs":wall,"setupCompileMs":setupMs,"scope":"synthetic analytic sphere + plane, point light visibility/shadows, diffuse shading and single reflected ray; not general GI, browser or native RT acceleration pipeline"]
print(String(data:try JSONSerialization.data(withJSONObject:result,options:.sortedKeys),encoding:.utf8)!)
if fail != 0 || frontFaceOccluded==0 || reflectedHits==0 || reflectedSky==0 || lit==0 {exit(1)}
