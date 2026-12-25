import Foundation
import Metal
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
let w=1920,h=1280,n=w*h
let dev=MTLCreateSystemDefaultDevice()!
let source=try String(contentsOfFile:"landscape.metal", encoding:.utf8)
let lib=try dev.makeLibrary(source:source,options:nil)
let p=try dev.makeComputePipelineState(function:lib.makeFunction(name:"render")!)
let buf=dev.makeBuffer(length:n*4,options:.storageModeShared)!
let stamp=dev.makeBuffer(length:n*4,options:.storageModeShared)!
var dims=SIMD2<UInt32>(UInt32(w),UInt32(h))
let q=dev.makeCommandQueue()!
let cmd=q.makeCommandBuffer()!
let enc=cmd.makeComputeCommandEncoder()!
enc.setComputePipelineState(p);enc.setBuffer(buf,offset:0,index:0);enc.setBuffer(stamp,offset:0,index:1);enc.setBytes(&dims,length:8,index:2)
enc.dispatchThreads(MTLSize(width:w,height:h,depth:1),threadsPerThreadgroup:MTLSize(width:16,height:8,depth:1));enc.endEncoding()
let start=Date();cmd.commit();cmd.waitUntilCompleted()
guard cmd.status == .completed else { fatalError(String(describing:cmd.error)) }
let elapsed=Date().timeIntervalSince(start)
let ptr=stamp.contents().assumingMemoryBound(to:UInt32.self);var mismatch=0
for i in 0..<n {if ptr[i] != UInt32(i+1){mismatch+=1}}
let data=Data(bytes:buf.contents(),count:n*4)
let provider=CGDataProvider(data:data as CFData)!
let image=CGImage(width:w,height:h,bitsPerComponent:8,bitsPerPixel:32,bytesPerRow:w*4,space:CGColorSpace(name:CGColorSpace.sRGB)!,bitmapInfo:CGBitmapInfo(rawValue:CGImageAlphaInfo.last.rawValue),provider:provider,decode:nil,shouldInterpolate:false,intent:.defaultIntent)!
let dest=CGImageDestinationCreateWithURL(URL(fileURLWithPath:"landscape-refined.png") as CFURL,UTType.png.identifier as CFString,1,nil)!
CGImageDestinationAddImage(dest,image,nil);guard CGImageDestinationFinalize(dest) else{fatalError("PNG")}
print("device=\(dev.name) width=\(w) height=\(h) workers=\(n) mismatches=\(mismatch) gpu_seconds=\(cmd.gpuEndTime-cmd.gpuStartTime) wall_seconds=\(elapsed)")
