import Foundation
import Metal
let device=MTLCreateSystemDefaultDevice()!
let src=try String(contentsOfFile:"votes.metal",encoding:.utf8)
let pipe=try device.makeComputePipelineState(function:device.makeLibrary(source:src,options:nil).makeFunction(name:"votes")!)
let count=1000000
let ratings:[UInt32]=[4,4,4,3,3,4,4,3,3,4,4,4,3,3,4,3,4,3,4,4,4,3,4,4,4,3,2,3,3,4,3,3,3,3,3,3,3,4,4,4,2,2,4,4,3,2,4,4,4,2,2,4,4,3,1,3,3,4,4,4,4,3,4,4,4,4,3,4,4,4]
let profiles:[UInt32]=[5,5,2,1,2,5,3,2,2,6,5,4,1,2,4,3,2,2,3,6,4,2,3,4,6,4,1,2,3,6,2,1,2,3,6,3,3,4,3,6,2,2,4,5,4,1,3,3,2,2,3,3,4,2,2,6,4,4,3,2,3,5,5,3,2,5,5,5,1,2]
let relevance:[UInt32]=[4,2,1,0,0,0,3,0,1,1,2,4,3,1,1,2,1,2,2,1,1,1,4,0,0,0,1,0,1,3,1,0,0,4,3,1,2,2,2,0,1,1,0,3,4,1,2,1,1,0,0,2,0,1,1,4,0,3,2,0,3,1,2,2,2,0,4,1,2,2,1,2,1,2,1,3,1,4,3,0,2,1,1,1,1,2,1,2,4,1,1,1,3,0,0,0,2,0,1,4]
let f=device.makeBuffer(bytes:relevance,length:relevance.count*4,options:.storageModeShared)!
let output=device.makeBuffer(length:count*16,options:.storageModeShared)!
let r=device.makeBuffer(bytes:ratings,length:ratings.count*4,options:.storageModeShared)!
let p=device.makeBuffer(bytes:profiles,length:profiles.count*4,options:.storageModeShared)!
let q=device.makeCommandQueue()!,cmd=q.makeCommandBuffer()!,e=cmd.makeComputeCommandEncoder()!
e.setComputePipelineState(pipe);e.setBuffer(output,offset:0,index:0);e.setBuffer(r,offset:0,index:1);e.setBuffer(p,offset:0,index:2);e.setBuffer(f,offset:0,index:3)
e.dispatchThreads(MTLSize(width:count,height:1,depth:1),threadsPerThreadgroup:MTLSize(width:128,height:1,depth:1));e.endEncoding();let start=Date();cmd.commit();cmd.waitUntilCompleted();guard cmd.status == .completed else {fatalError(String(describing:cmd.error))}
let v=output.contents().assumingMemoryBound(to:SIMD4<UInt32>.self);var vote=[Int](repeating:0,count:10),reason=Array(repeating:Array(repeating:0,count:8),count:10),byRole=Array(repeating:Array(repeating:0,count:10),count:10);var errors=0
func mix32(_ a:UInt32)->UInt32{var x=a;x ^= x >> 16;x = x &* 0x7feb352d;x ^= x >> 15;x = x &* 0x846ca68b;x ^= x >> 16;return x}
func ref(_ id:UInt32)->SIMD4<UInt32>{let role=Int(id%10);let w=(0..<7).map{j in profiles[role*7+j]*5+1+mix32(id &* 37 &+ UInt32(j*2197) &+ 0x13ac)%23};var best:UInt32=0,runner:UInt32=0;var winner=0,second=0;for k in 0..<10{let score=((0..<7).reduce(UInt32(0)){$0+w[$1]*ratings[k*7+$1]}+relevance[role*10+k]*(95+mix32(id &* 41 &+ 787)%50))*32+mix32(id &* 19 &+ UInt32(k*4177+19))%32;if k==0||score>best{runner=best;second=winner;best=score;winner=k}else if k==1||score>runner{runner=score;second=k}};var contribution = -100000,reason=0;for j in 0..<7{let d=Int(w[j])*(Int(ratings[winner*7+j])-Int(ratings[second*7+j]));if d>contribution{contribution=d;reason=j}};let fit=Int(95+mix32(id &* 41 &+ 787)%50)*(Int(relevance[role*10+winner])-Int(relevance[role*10+second]));if fit>contribution{reason=7};return SIMD4(UInt32(winner),UInt32(second),UInt32(reason)|(UInt32(role)<<8),best-runner)}
for i in 0..<count{let x=v[i];let a=Int(x.x),j=Int(x.z&255),role=Int(x.z>>8);if a>=10||j>=8||role>=10||x.y>=10||x.x==x.y {errors+=1;continue};vote[a]+=1;reason[a][j]+=1;byRole[role][a]+=1;if i%977==0&&x != ref(UInt32(i)){errors+=1}}
let meta:[String:Any]=["device":device.name,"count":count,"errors":errors,"parity_samples":(count-1)/977+1,"gpu_seconds":cmd.gpuEndTime-cmd.gpuStartTime,"dispatch_wall_seconds":Date().timeIntervalSince(start),"votes":vote,"reasons":reason,"by_role":byRole]
try JSONSerialization.data(withJSONObject:meta,options:[.prettyPrinted,.sortedKeys]).write(to:URL(fileURLWithPath:"results.json"))
try Data(bytes:output.contents(),count:count*16).write(to:URL(fileURLWithPath:"notes.bin"))
print(String(data:try JSONSerialization.data(withJSONObject:meta,options:[.sortedKeys]),encoding:.utf8)!)
