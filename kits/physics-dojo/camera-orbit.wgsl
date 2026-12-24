@group(0) @binding(0) var<storage,read> points: array<vec4<f32>>;
@group(0) @binding(1) var<storage,read_write> projections: array<vec4<f32>>;
@compute @workgroup_size(64)
fn orbit(@builtin(global_invocation_id) gid: vec3<u32>) {
 let id=gid.x; if(id>=36u*32u){return;}
 let view=id/32u;let idx=id%32u;
 let theta=f32(view)*6.283185307179586/36.0;
 let c=cos(theta);let s=sin(theta);let p=points[idx];
 let screenX=c*p.x-s*p.z;
 let depth=s*p.x+c*p.z;
 projections[id]=vec4<f32>(screenX,p.y,depth,1.0);
}
