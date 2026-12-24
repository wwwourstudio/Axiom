@group(0) @binding(0) var<storage,read> observations: array<f32>;
@group(0) @binding(1) var<storage,read> equations: array<f32>;
@group(0) @binding(2) var<storage,read> initial: array<f32>;
@group(0) @binding(3) var<storage,read> orders: array<u32>;
@group(0) @binding(4) var<storage,read_write> result: array<f32>;
@compute @workgroup_size(32)
fn physicsOrder(@builtin(global_invocation_id) gid: vec3<u32>) {
 let id=gid.x;
 if(id>=512u){return;}
 let seed=id%32u; let mode=(id/32u)%4u; let group=id/128u;
 var epochs=200u;
 if(group==0u){epochs=5u;} else if(group==1u){epochs=20u;} else if(group==2u){epochs=80u;}
 var a=initial[seed*3u];var b=initial[seed*3u+1u];var c=initial[seed*3u+2u];
 for(var stage=0u;stage<2u;stage++){
   let useObs=(mode==0u && stage==0u)||(mode==1u && stage==1u)||mode==2u;
   for(var e=0u;e<epochs;e++){
    for(var j=0u;j<40u;j++){
      let r=orders[seed*40u+((j+e)%40u)];
      let t=select(equations[r*2u],observations[r*2u],useObs);
      let y=select(equations[r*2u+1u],observations[r*2u+1u],useObs);
      let err=a+b*t+c*t*t-y;
      a-=0.025*err;b-=0.025*err*t;c-=0.025*err*t*t;
    }
   }
   result[id*6u+stage*3u]=a;result[id*6u+stage*3u+1u]=b;result[id*6u+stage*3u+2u]=c;
 }
}
