import Metal
import Foundation
import CryptoKit
import Darwin
struct Row: Decodable { let seed:Int; let map:String; let x:Int; let y:Int; let rgbSha256:String }
struct Fixtures: Decodable { let sourceSha256:String; let rows:[Row] }
let f=try JSONDecoder().decode(Fixtures.self,from:Data(contentsOf:URL(fileURLWithPath:"fixtures.json")))
guard f.rows.count==24, Set(f.rows.map{$0.seed}).count==24, f.rows.allSatisfy({$0.seed>=21001 && $0.seed<=21024}) else {fatalError("unexpected fixtures")}
let size=32, pixels=size*size, bytes=pixels*3
let setupStart=CFAbsoluteTimeGetCurrent()
guard let gpu=MTLCreateSystemDefaultDevice(), let queue=gpu.makeCommandQueue() else {fatalError("No Metal GPU")}
let shader="""
#include <metal_stdlib>
using namespace metal;
kernel void decodeFrame(const device uint *state [[buffer(0)]],device uint *out [[buffer(1)]],uint2 p [[thread_position_in_grid]]) {
 if(p.x>=32||p.y>=32) return;
 uint2 cell=p/4;
 uint color;
 if(cell.x==state[64] && cell.y==state[65]) color=108u|(231u<<8)|(245u<<16);
 else if(state[cell.y*8+cell.x]!=0) color=116u|(77u<<8)|(83u<<16);
 else color=29u|(41u<<8)|(55u<<16);
 out[p.y*32+p.x]=color;
}
"""
let lib=try gpu.makeLibrary(source:shader,options:nil)
let pipe=try gpu.makeComputePipelineState(function:lib.makeFunction(name:"decodeFrame")!)
let input=gpu.makeBuffer(length:66*4,options:.storageModeShared)!
let output=gpu.makeBuffer(length:pixels*4,options:.storageModeShared)!
let setupMS=(CFAbsoluteTimeGetCurrent()-setupStart)*1000
let runStart=CFAbsoluteTimeGetCurrent()
var gpuMS=0.0, submitWaitMS=0.0, copyMS=0.0, verifyMS=0.0, badPixels=0, badHashes=0, matching=0
var frameTimes=[Double]()
for row in f.rows {
 let frameStart=CFAbsoluteTimeGetCurrent()
 let map=row.map.map {UInt32(String($0))!}
 precondition(map.count==64 && map.allSatisfy{$0==0 || $0==1} && (0..<8).contains(row.x) && (0..<8).contains(row.y) && map[row.y*8+row.x]==0)
 let inp=input.contents().bindMemory(to:UInt32.self,capacity:66)
 for i in 0..<64 {inp[i]=map[i]};inp[64]=UInt32(row.x);inp[65]=UInt32(row.y)
 let s=CFAbsoluteTimeGetCurrent()
 let cb=queue.makeCommandBuffer()!,enc=cb.makeComputeCommandEncoder()!
 enc.setComputePipelineState(pipe);enc.setBuffer(input,offset:0,index:0);enc.setBuffer(output,offset:0,index:1)
 enc.dispatchThreads(MTLSize(width:32,height:32,depth:1),threadsPerThreadgroup:MTLSize(width:8,height:8,depth:1));enc.endEncoding();cb.commit();cb.waitUntilCompleted()
 guard cb.status == .completed else {fatalError("Metal dispatch failed \(String(describing:cb.error))")}
 submitWaitMS += (CFAbsoluteTimeGetCurrent()-s)*1000; gpuMS += (cb.gpuEndTime-cb.gpuStartTime)*1000
 let c=CFAbsoluteTimeGetCurrent()
 let out=output.contents().bindMemory(to:UInt32.self,capacity:pixels)
 var rgb=[UInt8](repeating:0,count:bytes)
 for i in 0..<pixels {let v=out[i];rgb[i*3]=UInt8(v&255);rgb[i*3+1]=UInt8((v>>8)&255);rgb[i*3+2]=UInt8((v>>16)&255)}
 copyMS += (CFAbsoluteTimeGetCurrent()-c)*1000
 let v=CFAbsoluteTimeGetCurrent()
 let digest=SHA256.hash(data:Data(rgb)).map{String(format:"%02x",$0)}.joined()
 if digest==row.rgbSha256 {matching+=1} else {badHashes+=1}
 // Independent CPU palette check of each unpacked RGB pixel.
 let floor:[UInt8]=[29,41,55], wall:[UInt8]=[116,77,83], marker:[UInt8]=[108,231,245]
 for py in 0..<32 { for px in 0..<32 {
   let x=px/4,y=py/4,idx=(py*32+px)*3
   let expected=(x==row.x&&y==row.y) ? marker : (map[y*8+x]==1 ? wall : floor)
   if rgb[idx] != expected[0] || rgb[idx+1] != expected[1] || rgb[idx+2] != expected[2] {badPixels+=1}
 } }
 verifyMS += (CFAbsoluteTimeGetCurrent()-v)*1000
 frameTimes.append((CFAbsoluteTimeGetCurrent()-frameStart)*1000)
}
let elapsed=(CFAbsoluteTimeGetCurrent()-runStart)*1000
let result:[String:Any]=["device":gpu.name,"frames":f.rows.count,"pixels":pixels*f.rows.count,"rgbBytes":bytes*f.rows.count,"matchingJavaScriptFrameHashes":matching,"frameHashMismatches":badHashes,"pixelMismatches":badPixels,"gpuReportedTotalMs":gpuMS,"commandSubmitAndWaitTotalMs":submitWaitMS,"unpackCopyTotalMs":copyMS,"cpuHashAndPixelVerificationTotalMs":verifyMS,"setupCompileMs":setupMS,"totalWallMs":elapsed,"worstVerifiedFrameMs":frameTimes.max()!,"sourceSha256":f.sourceSha256,"scope":"Fixed raster decoder only; not model training, image synthesis, browser GPU or full scene"]
print(String(data:try JSONSerialization.data(withJSONObject:result,options:.sortedKeys),encoding:.utf8)!)
if badPixels != 0 || badHashes != 0 {exit(1)}
