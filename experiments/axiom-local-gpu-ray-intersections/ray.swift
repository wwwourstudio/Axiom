import Metal
import Foundation
import Darwin
let side=96, frames=8, count=side*side
guard let device=MTLCreateSystemDefaultDevice(), let queue=device.makeCommandQueue() else { fatalError("No Metal device") }
let source="""
#include <metal_stdlib>
using namespace metal;
kernel void raytest(device float *dist [[buffer(0)]], constant uint &frame [[buffer(1)]], uint2 p [[thread_position_in_grid]]) {
 if(p.x>=96 || p.y>=96) return;
 float x=(float(p.x)+0.5f-48.0f)/48.0f;
 float y=(float(p.y)+0.5f-48.0f)/48.0f;
 float3 direction=normalize(float3(x,y,-1.f));
 float3 center=float3((float(frame)-3.5f)*0.035f,0.f,-3.f);
 float b=dot(direction,center);
 float c=dot(center,center)-1.f;
 float discriminant=b*b-c;
 float t=discriminant>=0.f ? b-sqrt(discriminant):-1.f;
 dist[p.y*96+p.x]=t>0.f?t:-1.f;
}
"""
let opts=MTLCompileOptions()
if #available(macOS 15.0, *) { opts.mathMode = .safe } else { opts.fastMathEnabled=false }
let library=try device.makeLibrary(source:source,options:opts)
let pipe=try device.makeComputePipelineState(function:library.makeFunction(name:"raytest")!)
let output=device.makeBuffer(length:count*MemoryLayout<Float>.stride,options:.storageModeShared)!
var hits=0, misses=0, failures=0, maxErr=0.0
var gpuMillis=0.0
let start=CFAbsoluteTimeGetCurrent()
for frame in 0..<frames {
 var f=UInt32(frame)
 let cb=queue.makeCommandBuffer()!, enc=cb.makeComputeCommandEncoder()!
 enc.setComputePipelineState(pipe)
 enc.setBuffer(output,offset:0,index:0)
 enc.setBytes(&f,length:MemoryLayout<UInt32>.size,index:1)
 enc.dispatchThreads(MTLSize(width:side,height:side,depth:1),threadsPerThreadgroup:MTLSize(width:8,height:8,depth:1))
 enc.endEncoding(); cb.commit(); cb.waitUntilCompleted()
 guard cb.status == .completed else {fatalError("Metal CB failed: \(String(describing:cb.error))")}
 gpuMillis += (cb.gpuEndTime-cb.gpuStartTime)*1000
 let actual=output.contents().bindMemory(to:Float.self,capacity:count)
 // Independent CPU double precision general (non-normalized ray) quadratic.
 let cx=(Double(frame)-3.5)*0.035
 for iy in 0..<side { for ix in 0..<side {
    let dx=(Double(ix)+0.5-48.0)/48.0, dy=(Double(iy)+0.5-48.0)/48.0
    let a=dx*dx+dy*dy+1, b = -2*(dx*cx+3), c=cx*cx+8
    let d=b*b-4*a*c
    let expected = d>=0 ? ((-b-sqrt(d))/(2*a))*sqrt(a) : -1.0
    let got=Double(actual[iy*side+ix])
    if expected>0 { hits+=1; let e=abs(got-expected);maxErr=max(maxErr,e);if !got.isFinite || got<=0 || e>0.0001 { failures+=1 } }
    else { misses+=1;if got != -1 { failures+=1 } }
 } }
}
let end=CFAbsoluteTimeGetCurrent()
let result:[String:Any]=["device":device.name,"isLowPower":device.isLowPower,"hasUnifiedMemory":device.hasUnifiedMemory,"supportsRaytracing":device.supportsRaytracing,"frames":frames,"rays":count*frames,"hits":hits,"misses":misses,"mismatches":failures,"maxAbsDepthError":maxErr,"gpuReportedMillis":gpuMillis,"elapsedMillisWithReadbackCPUCheck":(end-start)*1000,"mode":"Metal GPU compute shader analytic primary-ray sphere intersection, not hardware RT pipeline"]
let data=try JSONSerialization.data(withJSONObject:result,options:[.sortedKeys])
print(String(data:data,encoding:.utf8)!)
if failures>0 { exit(1) }
