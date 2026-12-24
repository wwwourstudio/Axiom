// Axiom school scorecard competition, synthetic bounded simulation.
// Author: Uncle Ted. No actual JEPA training, no self-replication.
const N=24,D=5,ROUNDS=15,LESSONS=Number(process.argv[2]||72);
const policies=[
 {name:'balanced',weights:[1,1,1,1,1],weak:1},
 {name:'core-focus',weights:[1.7,1.7,1.1,.45,.45],weak:.7},
 {name:'math-focus',weights:[1,2.1,1.3,.6,.6],weak:.8},
 {name:'team-focus',weights:[1,1,1,1.8,1.2],weak:1},
 {name:'creative-focus',weights:[1,1,1,1.2,1.8],weak:1},
 {name:'strongest-first',weights:[1,1,1,1,1],weak:-.5},
 {name:'weakest-first',weights:[1,1,1,1,1],weak:2},
 {name:'broad-core',weights:[1.3,1.3,1.2,1,1],weak:1.5},
 {name:'random',weights:[1,1,1,1,1],weak:0}
];
function random(seed){let x=seed>>>0;return ()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};}
function cohort(seed,p){
 const rng=random(seed);let grads=0,qualified=0,dropouts=0,team=0,creative=0,mean=0,used=0;
 for(let n=0;n<N;n++){
   const s=Array.from({length:D},()=>.07+.17*rng()), apt=Array.from({length:D},()=>.72+.56*rng());
   let left=false;
   for(let t=0;t<LESSONS;t++){
     let best=-1,subject=0;
     for(let k=0;k<D;k++){const z=p.weights[k]*Math.exp(-p.weak*s[k])*rng();if(z>best){best=z;subject=k;}}
     const gain=.108*apt[subject]*(1-s[subject])*(.65+.7*rng());
     for(let k=0;k<D;k++){s[k]=Math.min(1,s[k]+(k===subject?gain:.006*(1-s[k])*(subject===3?1.5:1)));}
     used++;
     // High school admission gate (after three of six stages).
     if(t===LESSONS/2-1&&(s[0]<.48||s[1]<.48)){dropouts++;left=true;break;}
   }
   if(left)continue;
   const avg=s.reduce((a,b)=>a+b,0)/D, lo=Math.min(...s);
   // unseen exam noise, independent of the curriculum's labels
   const fresh=s.map(v=>Math.max(0,Math.min(1,v+.08*(rng()-.5))));
   const nominal=fresh[0]>.71&&fresh[1]>.71&&(fresh[0]+fresh[1]+fresh[2])/3>.73;
   const full=nominal&&Math.min(...fresh)>.65&&fresh[3]>.70&&fresh[4]>.70;
   grads+=+nominal;qualified+=+full;team+=fresh[3];creative+=fresh[4];mean+=avg;
 }
 return {grads,qualified,dropouts,team:team/N,creative:creative/N,mean:mean/N,used};
}
function evaluate(x,style){
 if(style==='raw')return x.grads/N;
 return x.qualified/N+.15*x.team+.15*x.creative+.15*x.mean-.05*x.used/(N*LESSONS);
}
function school(seed,style){
 let sums=Array(policies.length).fill(0),counts=Array(policies.length).fill(0);
 const stream=random(seed^59117);
 for(let t=0;t<ROUNDS;t++){
   const choice=style==='fixed'?0:t<policies.length?t:stream()<.12?Math.floor(stream()*policies.length):sums.reduce((best,v,i)=>v/counts[i]>sums[best]/counts[best]?i:best,0);
   const x=cohort(seed+8849*t,policies[choice]);counts[choice]++;sums[choice]+=evaluate(x,style);
 }
 const chosen=style==='fixed'?0:sums.reduce((b,v,i)=>v/counts[i]>sums[b]/counts[b]?i:b,0);
 const assessments=Array.from({length:8},(_,i)=>cohort((seed^5191931)+15731*i,policies[chosen]));
 const out={}; for(const k of Object.keys(assessments[0]))out[k]=assessments.reduce((s,x)=>s+x[k],0)/8;
 return {...out,policy:policies[chosen].name};
}
export function experiment(){
 const results={};for(const style of ['fixed','raw','balanced']){
   const rs=Array.from({length:96},(_,i)=>school(5701+7919*i,style)),summary={};
   for(const k of ['grads','qualified','dropouts','team','creative','mean','used'])summary[k]=rs.reduce((s,r)=>s+r[k],0)/rs.length;
   summary.policy=Object.fromEntries(policies.map(p=>[p.name,rs.filter(x=>x.policy===p.name).length]));
   results[style]=summary;
 }
 return results;
}

import {pathToFileURL} from 'node:url';
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href) console.log(JSON.stringify(experiment(),null,2));
