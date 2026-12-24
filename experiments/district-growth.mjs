// Hypothetical school district capacity projection. No real agents, spend or provisioning.
// Author: Uncle Ted.
function rng(seed){let x=seed>>>0;return ()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};}
export function run(seed,{cap=8,rate=0,teacherRate=.28,eliteRate=.5,parentBoost=.02,expand=true}={}){
 const random=rng(seed),schools=[{p:.67,streak:0,bornAt:0,seats:20}],history=[];let reserve=0,total=0,slots=0,credits=0,descendants=0;
 for(let c=0;c<12;c++){
   let grads=0,certified=0,eligible=[],earned=0;
   for(const s of schools){
     const n=s.seats;slots+=n;let g=0,t=0;
     for(let i=0;i<n;i++){const child=credits>0;if(child){credits--;descendants++;}if(random()<Math.min(.95,s.p+(child?parentBoost:0))){g++;if(random()<eliteRate)earned++;}else if(random()<teacherRate)t++;}
     grads+=g;certified+=t;
     const teamPass=random()<.90; // assumed independently assessed school teamwork, not evidence
     s.streak=g>=Math.ceil(.6*n)&&teamPass?s.streak+1:0;
     s.p=Math.min(.9,s.p+rate);
     if(s.streak>=3)eligible.push(s);
   }
   reserve+=certified;total+=grads;credits+=earned;
   const during=schools.length;
   if(expand)for(const s of schools){if(s.seats===20&&reserve>=1){s.seats=25;reserve--;}}
   if(expand)for(const s of eligible){
     if(schools.length>=cap||reserve<3)break;
     schools.push({p:Math.max(.40,s.p-.03),streak:0,bornAt:c+1,seats:25});reserve-=3;s.streak=0;
   }
   history.push({cohort:c+1,schoolsDuring:during,schoolsNext:schools.length,grads,total,reserve,slots});
 }
 return {total,slots,schools:schools.length,finalGrads:history.at(-1).grads,descendants,history};
}
export function report(){
 const modes=[
 ['fixed one', {expand:false,rate:0}],
 ['fixed one learning', {expand:false,rate:.015}],
 ['grow no learning', {expand:true,rate:0}],
 ['grow moderate learning', {expand:true,rate:.015}],
 ['grow faster learning',{expand:true,rate:.03}],
 ['grow moderate low teacher supply',{expand:true,rate:.015,teacherRate:.08}],
 ['grow moderate cap four',{expand:true,rate:.015,cap:4}],['grow moderate no inherited benefit',{expand:true,rate:.015,parentBoost:0}],['grow moderate all doctorate eligible',{expand:true,rate:.015,eliteRate:1}]];
 return Object.fromEntries(modes.map(([label,opt])=>{
  const rr=Array.from({length:1000},(_,i)=>run(131+i*7919,opt));
  const avg=k=>rr.reduce((s,x)=>s+x[k],0)/rr.length;
  const sorted=rr.map(x=>x.total).sort((a,b)=>a-b);
  return [label,{total:avg('total'),p10:sorted[100],p90:sorted[900],schools:avg('schools'),finalGrads:avg('finalGrads'),slots:avg('slots'),qualificationRate:avg('total')/avg('slots'),descendants:avg('descendants')}];
 }));
}

import {pathToFileURL} from 'node:url';
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href)console.log(JSON.stringify(report(),null,2));
