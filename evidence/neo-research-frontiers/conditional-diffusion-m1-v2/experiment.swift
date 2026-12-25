import Foundation
import Metal
import AppKit

let w=32,h=32,F=28,T=16,n=w*h*3
struct RNG {
    var state:UInt64
    mutating func next()->UInt64 { state &+= 0x9e3779b97f4a7c15; var z=state; z=(z^(z>>30)) &* 0xbf58476d1ce4e5b9; z=(z^(z>>27)) &* 0x94d049bb133111eb; return z^(z>>31) }
    mutating func uniform()->Float { Float(Double(next()>>40)/16777216.0) }
    mutating func normal()->Float { let a=max(uniform(),1e-7);return sqrt(-2*log(a))*cos(2*Float.pi*uniform()) }
}
func clamp(_ v:Float)->Float { min(1,max(-1,v)) }
func pix(_ rgb:[Float],_ x:Int,_ y:Int,_ c:Int)->Float { rgb[(min(h-1,max(0,y))*w+min(w-1,max(0,x)))*3+c] }
// Procedural original scene families: gradient sky, sun and two mountain
// silhouettes; abstract overlapping discs, boxes and triangles. No source images.
func scene(_ seed:UInt64)->[Float] {
    var rng=RNG(state:seed)
    let mode=Int(rng.next()%3)
    let colors=(0..<6).map{_ in (0..<3).map{_ in rng.uniform()*1.55-0.75}}
    let cx=0.2+0.6*rng.uniform(),cy=0.15+0.35*rng.uniform(),rad=0.07+0.12*rng.uniform()
    let p1=0.2+0.6*rng.uniform(),p2=0.2+0.6*rng.uniform()
    let offset=rng.uniform()*0.2
    var out=[Float](repeating:0,count:n)
    for y in 0..<h { for x in 0..<w {
        let u=(Float(x)+0.5)/Float(w),v=(Float(y)+0.5)/Float(h)
        var col=[Float](repeating:0,count:3)
        for c in 0..<3 { col[c]=colors[0][c]*(1-v)+colors[1][c]*v }
        if mode==0 {
            if hypot(u-cx,v-cy)<rad { col=[0.9,0.64,0.30] }
            let m1=0.48+offset+abs(u-p1)*0.62
            let m2=0.62+abs(u-p2)*0.48
            if v>m1 { col=colors[2] }
            if v>m2 { col=colors[3] }
            if v>0.84 { col=colors[4] }
        } else if mode==1 {
            if hypot(u-cx,v-cy)<rad*1.65 {col=colors[2]}
            if abs(u-p1)<0.14 && abs(v-0.63)<0.16 {col=colors[3]}
            if v>0.45 && v<0.88 && abs(u-p2)<(v-0.45)*0.56 {col=colors[4]}
        } else {
            if abs(u-cx)<0.12 && abs(v-cy)<0.21 {col=colors[2]}
            if hypot(u-p1,v-0.62)<0.21 {col=colors[3]}
            if abs(v-(0.78-0.36*u))<0.05 {col=colors[4]}
        }
        for c in 0..<3 { out[(y*w+x)*3+c]=clamp(col[c]) }
    }}
    return out
}
func guideFor(_ image:[Float])->[Float] {
    var g=[Float](repeating:0,count:n)
    for by in stride(from:0,to:h,by:4) { for bx in stride(from:0,to:w,by:4) {
        for c in 0..<3 {
            var total:Float=0
            for dy in 0..<4 { for dx in 0..<4 { total += pix(image,bx+dx,by+dy,c) }}
            let avg=total/16
            for dy in 0..<4 { for dx in 0..<4 { g[((by+dy)*w+bx+dx)*3+c]=avg }}
        }
    }}
    return g
}
func features(_ noisy:[Float],_ guide:[Float],_ x:Int,_ y:Int,_ c:Int)->[Float] {
    var v:[Float]=[1];v.reserveCapacity(F)
    let center=pix(guide,x,y,c)
    for dy in -1...1 { for dx in -1...1 {v.append(pix(noisy,x+dx,y+dy,c)-pix(guide,x+dx,y+dy,c))}}
    v.append(center)
    var mean:Float=0
    for dy in -1...1 { for dx in -1...1 {mean += pix(guide,x+dx,y+dy,c)}}
    v.append(mean/9-center)
    for dy in -1...1 { for dx in -1...1 where dx != 0 || dy != 0 { v.append(pix(guide,x+4*dx,y+4*dy,c)-center) }}
    let fx=(Float(x%4)+0.5)/4-0.5, fy=(Float(y%4)+0.5)/4-0.5
    let l=pix(guide,x-4,y,c)-center, r=pix(guide,x+4,y,c)-center
    let u=pix(guide,x,y-4,c)-center, d=pix(guide,x,y+4,c)-center
    let cross=pix(guide,x+4,y+4,c)-pix(guide,x-4,y+4,c)-pix(guide,x+4,y-4,c)+pix(guide,x-4,y-4,c)
    let corner=pix(guide,x+(fx<0 ? -4:4),y+(fy<0 ? -4:4),c)-center
    v += [fx,fy,abs(fx)*(fx<0 ? l:r),abs(fy)*(fy<0 ? u:d),fx*fx*(l+r),fy*fy*(u+d),fx*fy*cross,abs(fx*fy)*corner]
    return v
}
func solve(_ lhs:[[Double]],_ rhs:[Double])->[Float] {
    var a=lhs, b=rhs
    for i in 0..<F {
        var pivot=i
        for k in i..<F { if abs(a[k][i])>abs(a[pivot][i]) {pivot=k} }
        a.swapAt(i,pivot);b.swapAt(i,pivot)
        let d=a[i][i];precondition(abs(d)>1e-12)
        for j in i..<F {a[i][j]/=d};b[i]/=d
        for k in 0..<F where k != i {
            let q=a[k][i]
            for j in i..<F {a[k][j]-=q*a[i][j]}
            b[k]-=q*b[i]
        }
    }
    return b.map(Float.init)
}
func noise(_ x:[Float],_ a:Float,_ seed:UInt64)->[Float] {
    var rng=RNG(state:seed)
    return x.map{ sqrt(a)*$0+sqrt(1-a)*rng.normal() }
}
var alpha:[Float]=[1]
for t in 1...T { let beta:Float=0.05+0.40*Float(t-1)/Float(T-1);alpha.append(alpha[t-1]*(1-beta)) }
let trainingSeeds=(0..<64).map{ UInt64(1000+$0) }
let testSeeds=(0..<24).map{ UInt64(12000+$0) }
let training=trainingSeeds.map{let x=scene($0);return (x,guideFor(x))}
let trainStart=Date()
var weights:[Float]=[]
var guideWeights:[Float]=[]
// Fixed design: t=0 comparator observes only coarse-guide spatial features.
// Remaining levels mix true noisy scenes and guide-noised scenes to train
// a residual head for both denoising and conditional-generation paths.
for t in 0...T {
    var a=Array(repeating:Array(repeating:0.0,count:F),count:F),b=[Double](repeating:0,count:F)
    for (i,pair) in training.enumerated() {
        let (x0,g)=pair, xt=t==0 ? g : noise((i+t)%2==0 ? x0:g,alpha[t],UInt64(280000+t*1000+i))
        for y in stride(from:i%2,to:h,by:2) { for x in stride(from:(i/2)%2,to:w,by:2) { for c in 0..<3 {
            let f=features(xt,g,x,y,c).map(Double.init), target=Double(pix(x0,x,y,c)-pix(g,x,y,c))
            for j in 0..<F {b[j]+=f[j]*target;for k in 0..<F {a[j][k]+=f[j]*f[k]}}
        }}}
    }
    for j in 0..<F {a[j][j]+=(j>=1 && j<=9) ? 32.0 : 1.0}
    let fit=solve(a,b)
    if t==0 {guideWeights=fit} else {weights += fit}
}
let trainSec=Date().timeIntervalSince(trainStart)
guard let device=MTLCreateSystemDefaultDevice(),let queue=device.makeCommandQueue() else {fatalError("No Metal device")}
let source=try String(contentsOfFile:"diffusion.metal",encoding:.utf8)
let options=MTLCompileOptions();options.mathMode = .safe
let library=try device.makeLibrary(source:source,options:options)
let pipeline=try device.makeComputePipelineState(function:library.makeFunction(name:"diffusion_step")!)
func makeBuf(_ a:[Float])->MTLBuffer { a.withUnsafeBytes{ device.makeBuffer(bytes:$0.baseAddress!,length:$0.count,options:.storageModeShared)! } }
let wb=makeBuf(weights)
func cpuStep(_ noisy:[Float],_ g:[Float],_ t:Int)->[Float] {
    var result=[Float](repeating:0,count:n);let off=(t-1)*F
    for y in 0..<h { for x in 0..<w { for c in 0..<3 {
        let f=features(noisy,g,x,y,c);var p=weights[off]
        for i in 1..<F {p+=weights[off+i]*f[i]}
        p=clamp(p+g[(y*w+x)*3+c]);let a=alpha[t],prev=alpha[t-1],idx=(y*w+x)*3+c
        let eps=(noisy[idx]-sqrt(a)*p)/sqrt(max(1-a,1e-8))
        result[idx]=sqrt(prev)*p+sqrt(max(0,1-prev))*eps
    }}}
    return result
}
func gpuStep(_ noisy:[Float],_ g:[Float],_ t:Int)->[Float] {
    let ib=makeBuf(noisy),gb=makeBuf(g), ob=device.makeBuffer(length:n*4,options:.storageModeShared)!
    let args:[Float]=[Float(w),Float(h),alpha[t],alpha[t-1],Float((t-1)*F)]
    let cmd=queue.makeCommandBuffer()!, enc=cmd.makeComputeCommandEncoder()!
    enc.setComputePipelineState(pipeline);enc.setBuffer(ib,offset:0,index:0);enc.setBuffer(gb,offset:0,index:1)
    enc.setBuffer(wb,offset:0,index:2);enc.setBuffer(ob,offset:0,index:3)
    args.withUnsafeBytes{enc.setBytes($0.baseAddress!,length:$0.count,index:4)}
    enc.dispatchThreads(MTLSize(width:n,height:1,depth:1),threadsPerThreadgroup:MTLSize(width:min(pipeline.maxTotalThreadsPerThreadgroup,128),height:1,depth:1))
    enc.endEncoding();cmd.commit();cmd.waitUntilCompleted()
    guard cmd.status == .completed else{fatalError("Metal command failed: \(String(describing:cmd.error))")}
    return Array(UnsafeBufferPointer(start:ob.contents().assumingMemoryBound(to:Float.self),count:n))
}
func conditionOnly(_ g:[Float])->[Float] {
    var out=[Float](repeating:0,count:n)
    for y in 0..<h { for x in 0..<w { for c in 0..<3 {
        let feat=features(g,g,x,y,c);var p:Float=0
        for j in 0..<F {p+=guideWeights[j]*feat[j]}
        let k=(y*w+x)*3+c;out[k]=clamp(g[k]+p)
    }}}
    return out
}
func mse(_ a:[Float],_ b:[Float])->Double { zip(a,b).reduce(0.0){v,p in let d=Double(p.0-p.1);return v+d*d}/Double(n) }
func maxError(_ a:[Float],_ b:[Float])->Float { zip(a,b).reduce(0){max($0,abs($1.0-$1.1))} }
func reverse(_ start:[Float],_ guide:[Float])->([Float],Float,Float) {
    var cpu=start,gpu=start,delta:Float=0,local:Float=0
    for t in stride(from:T,through:1,by:-1){
        let sameInput=cpuStep(gpu,guide,t)
        let next=gpuStep(gpu,guide,t)
        local=max(local,maxError(next,sameInput))
        cpu=cpuStep(cpu,guide,t);gpu=next;delta=max(delta,maxError(cpu,gpu))
    }
    return(gpu,delta,local)
}
func png(_ panels:[[Float]],_ path:String) {
    let scale=8,pw=w*scale,ph=h*scale,totalW=pw*panels.count
    let bitmap=NSBitmapImageRep(bitmapDataPlanes:nil,pixelsWide:totalW,pixelsHigh:ph,bitsPerSample:8,samplesPerPixel:3,hasAlpha:false,isPlanar:false,colorSpaceName:.deviceRGB,bytesPerRow:totalW*3,bitsPerPixel:24)!
    let dest=bitmap.bitmapData!
    for y in 0..<ph { for x in 0..<totalW {
        let p=x/pw,sx=(x%pw)/scale,sy=y/scale
        for c in 0..<3 {dest[(y*totalW+x)*3+c]=UInt8((clamp(panels[p][(sy*w+sx)*3+c])+1)*127.5)}
    }}
    try! bitmap.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:path))
}
var rows:[[String:Any]]=[];let evalStart=Date()
var maxChain:Float=0,maxLocal:Float=0
for (i,seed) in testSeeds.enumerated(){
    let x0=scene(seed),g=guideFor(x0)
    let start=noise(x0,alpha[T],UInt64(999000+i))
    let genStart=noise(g,alpha[T],UInt64(1009000+i))
    let (recovered,err,local)=reverse(start,g)
    let (generated,err2,local2)=reverse(genStart,g)
    maxChain=max(maxChain,max(err,err2));maxLocal=max(maxLocal,max(local,local2))
    rows.append(["seed":seed,"guide_mse":mse(g,x0),"learned_condition_only_mse":mse(conditionOnly(g),x0),"no_refinement_mse":mse(start.map(clamp),x0),"denoised_mse":mse(recovered,x0),
                 "guide_noisy_mse":mse(genStart.map(clamp),x0),"guide_conditioned_generated_mse":mse(generated,x0)])
    if i==0 {png([x0,g,conditionOnly(g),start,recovered,generated],"sample.png");png([generated],"generated.png")}
}
func mean(_ key:String)->Double {rows.reduce(0.0){$0+($1[key] as! Double)}/Double(rows.count)}
let report:[String:Any]=["gpu":device.name,"training_scenes":trainingSeeds.count,"heldout_scenes":testSeeds.count,
    "training_seeds":trainingSeeds,"heldout_seeds":testSeeds,"parameters":weights.count,"steps":T,"alpha_bar":alpha,
    "training_seconds":trainSec,"eval_seconds":Date().timeIntervalSince(evalStart),"max_CPU_GPU_chain_abs_error":maxChain,
    "max_CPU_GPU_same_input_step_abs_error":maxLocal,"test_mse_guide":mean("guide_mse"),"test_mse_unrefined":mean("no_refinement_mse"),
    "test_mse_denoised":mean("denoised_mse"),"test_mse_learned_condition_only":mean("learned_condition_only_mse"),"test_mse_guide_noisy":mean("guide_noisy_mse"),"test_mse_guide_conditioned_generated":mean("guide_conditioned_generated_mse"),
    "test_scenes":rows,"model":"multiscale guide-conditioned learned residual x0 predictor; deterministic DDIM reverse diffusion; original 32x32 synthetic scenes",
    "no_data_external":true,"heldout_used_for_tuning":false,"all_reverse_steps_on_Metal":true]
let model:[String:Any]=["version":1,"width":w,"height":h,"features":F,"steps":T,"alpha_bar":alpha,"weights":weights,"guide_only_weights":guideWeights]
func save(_ obj:Any,_ p:String){try! JSONSerialization.data(withJSONObject:obj,options:[.prettyPrinted,.sortedKeys]).write(to:URL(fileURLWithPath:p))}
save(report,"report.json");save(model,"weights.json")
let concise=report.filter{$0.key != "test_scenes" && $0.key != "training_seeds" && $0.key != "heldout_seeds" && $0.key != "alpha_bar"}
print(String(data:try JSONSerialization.data(withJSONObject:concise,options:[.prettyPrinted,.sortedKeys]),encoding:.utf8)!)
precondition(maxLocal<0.0001 && maxChain<0.001,"CPU/Metal mismatch")


