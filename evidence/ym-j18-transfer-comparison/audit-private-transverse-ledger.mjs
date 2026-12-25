// Author: Uncle Ted. Exact finite geometry audit, not simulation.
console.log(JSON.stringify((()=>{
const steps=[[1,0,0],[-1,0,0],[0,1,0],[0,-1,0],[0,0,1],[0,0,-1]], names=['ν','−ν','ρ','−ρ','σ','−σ'];
const scale=5n*6n**6n;
const key=a=>a.join(',');
const adj=(a,b)=>a.map((x,i)=>x+b[i]);
const reduce=(p,s)=>p.length&&p[p.length-1]===(s^1)?p.slice(0,-1):[...p,s];
const tos=(a,N)=>a.map((x,i)=>N[i]===Infinity?x:(x%N[i]+N[i])%N[i]);
const end=(p,N)=>tos(p.reduce((x,s)=>adj(x,steps[s]),[0,0,0]),N);
function assert(x){if(!x)throw Error('gate');}
let records=[];
for(let n0 of [4,8,Infinity])for(let n1 of [4,8,Infinity])for(let n2 of [4,8,Infinity]){
let N=[n0,n1,n2],m=new Map(steps.map((_,i)=>[`${i}`,i===0?scale:-scale/5n]));let picked=[];
for(let target of [[1,0,0],[0,0,0],[1,1,0],[1,1,1],[-1,0,0],[0,1,0]]){
 let inp=[];
 for(let[k,w]of m){let p=k===''?[]:k.split(',').map(Number);if(key(end(p,N))===key(tos(target,N))){inp.push([p,w]);m.delete(k)}}
 picked.push(inp.map(([p,w])=>[p.map(x=>names[x]).join(' '),String(w)]));
 for(let[p,w]of inp)for(let s=0;s<6;s++){assert(w%6n===0n);let k=key(reduce(p,s));m.set(k,(m.get(k)||0n)+w/6n)}
 for(let[k,w]of m)if(!w)m.delete(k);
 assert([...m.values()].reduce((a,b)=>a+b,0n)===0n)
}
let privateEdges=[],a=tos([1,1,1],N),b=tos([1,1,2],N),e=[key(a),key(b)].sort().join('|');
for(let[k,w]of m){let p=k===''?[]:k.split(',').map(Number),pos=[0,0,0],count=0;
for(let s of p){let next=adj(pos,steps[s]);assert(next.every(x=>Math.abs(x)<=2));if([key(tos(pos,N)),key(tos(next,N))].sort().join('|')===e)count++;pos=next}
if(count)privateEdges.push([p.map(x=>names[x]).join(' '),count,String(w)])}
records.push({N:N.map(x=>x===Infinity?'∞':x),picked,privateEdges,maxD:Math.max(...[...m.keys()].map(k=>k===''?0:k.split(',').length))})
}
let first=records[0];
assert(records.every(x=>JSON.stringify(x.picked)===JSON.stringify(first.picked)&&JSON.stringify(x.privateEdges)===JSON.stringify(first.privateEdges)&&x.maxD===4));
assert(JSON.stringify(first.picked)===JSON.stringify([[['ν',String(scale)]],[['',String(scale/6n)]],[['ν ρ',String(scale/6n)]],[['ν ρ σ',String(scale/36n)]],[['−ν',String(-31n*scale/180n)]],[['ρ',String(-31n*scale/180n)],['ν ρ −ν',String(scale/36n)]]]));
assert(JSON.stringify(first.privateEdges)===JSON.stringify([['ν ρ σ σ',1,String(scale/216n)]]));
return {pass:true,tests:records.length,scale:String(scale),first};
})(),null,2));
