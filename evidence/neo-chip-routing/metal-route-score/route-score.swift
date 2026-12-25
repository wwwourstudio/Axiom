import Foundation
import Metal
import Darwin
guard let gpu = MTLCreateSystemDefaultDevice(), let queue = gpu.makeCommandQueue() else { fatalError("Metal unavailable") }
let n=1_000_000, w=128
let source = """
#include <metal_stdlib>
using namespace metal;
kernel void route_score(device const uint4 *q [[buffer(0)]],
    device const uint *h [[buffer(1)]], device const uint *v [[buffer(2)]],
    device uint2 *out [[buffer(3)]], constant uint &n [[buffer(4)]],
    uint i [[thread_position_in_grid]]) {
    if(i>=n) return;
    uint4 a=q[i]; uint x0=a.x, y0=a.y, x1=a.z, y1=a.w;
    uint lo=min(x0,x1), hi=max(x0,x1), ly=min(y0,y1), hy=max(y0,y1);
    uint hx0=h[y0*128+hi]-h[y0*128+lo], hx1=h[y1*128+hi]-h[y1*128+lo];
    uint vy0=v[x0*128+hy]-v[x0*128+ly], vy1=v[x1*128+hy]-v[x1*128+ly];
    out[i]=uint2(hx0+vy1,hx1+vy0);
}
"""
let library=try gpu.makeLibrary(source:source, options:nil)
let pipeline=try gpu.makeComputePipelineState(function:library.makeFunction(name:"route_score")!)
var rng:UInt64=488373
func next()->UInt32 {rng = rng &* 6364136223846793005 &+ 1; return UInt32(truncatingIfNeeded:rng >> 32)}
var h=[UInt32](repeating:0,count:w*w),v=h
for y in 0..<w { for x in 1..<w { h[y*w+x]=h[y*w+x-1]+(next()%23)+1; v[y*w+x]=v[y*w+x-1]+(next()%23)+1 } }
var q=[SIMD4<UInt32>]()
q.reserveCapacity(n)
for _ in 0..<n {q.append(SIMD4(next()%128,next()%128,next()%128,next()%128))}
func makeBuffer<T>(_ a:[T])->MTLBuffer {a.withUnsafeBytes {gpu.makeBuffer(bytes:$0.baseAddress!,length:$0.count,options:.storageModeShared)!}}
let qb=makeBuffer(q),hb=makeBuffer(h),vb=makeBuffer(v),ob=gpu.makeBuffer(length:n*MemoryLayout<SIMD2<UInt32>>.stride,options:.storageModeShared)!
var count=UInt32(n)
var samples:[Double]=[],gpuTimes:[Double]=[]
for rep in 0..<6 {
 let st=DispatchTime.now().uptimeNanoseconds
 let cb=queue.makeCommandBuffer()!, en=cb.makeComputeCommandEncoder()!
 en.setComputePipelineState(pipeline);en.setBuffer(qb,offset:0,index:0);en.setBuffer(hb,offset:0,index:1);en.setBuffer(vb,offset:0,index:2);en.setBuffer(ob,offset:0,index:3);en.setBytes(&count,length:4,index:4)
 en.dispatchThreads(MTLSize(width:n,height:1,depth:1),threadsPerThreadgroup:MTLSize(width:256,height:1,depth:1));en.endEncoding();cb.commit();cb.waitUntilCompleted()
 guard cb.status == .completed else {fatalError("GPU command failed \(String(describing:cb.error))")}
 let elapsed=Double(DispatchTime.now().uptimeNanoseconds-st)/1e6
 if rep>0 {samples.append(elapsed);gpuTimes.append((cb.gpuEndTime-cb.gpuStartTime)*1000)}
}
let output=ob.contents().bindMemory(to:SIMD2<UInt32>.self,capacity:n)
var checksum:UInt64=0, cpu=[SIMD2<UInt32>](repeating:.zero,count:n)
let t0=DispatchTime.now().uptimeNanoseconds
for i in 0..<n {
 let a=q[i];let x0=Int(a.x),y0=Int(a.y),x1=Int(a.z),y1=Int(a.w)
 let lo=min(x0,x1),hi=max(x0,x1),ly=min(y0,y1),hy=max(y0,y1)
 cpu[i]=SIMD2((h[y0*w+hi]-h[y0*w+lo])+(v[x1*w+hy]-v[x1*w+ly]),(h[y1*w+hi]-h[y1*w+lo])+(v[x0*w+hy]-v[x0*w+ly]))
}
let cpuMs=Double(DispatchTime.now().uptimeNanoseconds-t0)/1e6
var bad=0
for i in 0..<n {if output[i] != cpu[i] {bad+=1};checksum &+= UInt64(output[i].x)+UInt64(output[i].y)}
print("GPU=\(gpu.name) candidates=\(n) paths_scored=\(2*n) mismatches=\(bad) checksum=\(checksum)")
print("GPU_command_buffer_ms=\(gpuTimes.sorted()[2]) GPU_end_to_end_ms=\(samples.sorted()[2]) CPU_single_thread_ms=\(cpuMs)")
