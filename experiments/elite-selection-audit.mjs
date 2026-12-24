// Synthetic bounded academy selection audit. No agents spawned, no real models trained.
// Author: Uncle Ted.
export function audit(seed, mode){
 let x=seed>>>0;const r=()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};
 const N=24, D=5, generations=16; let nextId=0;
 const noise=()=>r()+r()+r()-1.5;
 const fresh=()=>({id:nextId++,skill:Array.from({length:D},()=>.20+.48*r()),lineage:nextId});
 let pop=Array.from({length:N},fresh), clones=0, qualified=0, rejected=0, maxPop=N, finals=[];
 for(let gen=0;gen<generations;gen++){
  // Bounded common curriculum: each student improves on one specialty and retains others imperfectly.
  const trained=pop.map(a=>{let skill=a.skill.map(v=>Math.max(0,Math.min(1,v*.995+.037*(1-v)+.025*noise())));const k=skill.indexOf(Math.max(...skill));skill[k]=Math.min(1,skill[k]+.15*(1-skill[k]));return {...a,skill};});
  // Two distinct noisy assessments of specialty + breadth; no qualification solely from one lucky exam.
  const graded=trained.map(a=>{const max=Math.max(...a.skill),mean=a.skill.reduce((s,v)=>s+v,0)/D;const k=a.skill.indexOf(max);const z=.70*max+.30*mean;const p1=z+.035*noise(),p2=z+.035*noise();return {...a,z,k,pass:p1>=.67&&p2>=.67,elite:p1>=.73&&p2>=.73};});
  const passed=graded.filter(a=>a.pass), elite=graded.filter(a=>a.elite).sort((a,b)=>b.z-a.z);
  qualified+=passed.length;const failed=graded.filter(a=>!a.pass);rejected+=failed.length;
  const survivors=passed.map(a=>({id:a.id,skill:a.skill,lineage:a.lineage}));
  let slots=Math.min(failed.length,elite.length); // no more than one child per independently qualifying elite
  if(mode==='fresh')slots=0;
  let parents=[];
  if(mode==='rank'){parents=elite.slice(0,slots);}
  if(mode==='diverse'){
    const pool=[...elite],used=new Set(),specialty=new Set(),counts=new Map();for(const a of survivors)counts.set(a.lineage,(counts.get(a.lineage)||0)+1);
    while(parents.length<slots&&pool.length){pool.sort((a,b)=>(Number(!used.has(b.lineage))+Number(!specialty.has(b.k)))-(Number(!used.has(a.lineage))+Number(!specialty.has(a.k)))||b.z-a.z);const p=pool.shift();if((counts.get(p.lineage)||0)>=3)continue;parents.push(p);counts.set(p.lineage,(counts.get(p.lineage)||0)+1);used.add(p.lineage);specialty.add(p.k);}
  }
  for(const p of parents){survivors.push({id:nextId++,lineage:p.lineage,skill:p.skill.map(v=>Math.min(1,Math.max(0,v+.05*noise())))});clones++;}
  while(survivors.length<N)survivors.push(fresh());
  pop=survivors;maxPop=Math.max(maxPop,pop.length);
  finals=graded;
 }
 const mean=finals.reduce((s,a)=>s+a.z,0)/N;
 const coverage=new Set(finals.filter(a=>a.elite).map(a=>a.k)).size;
 return {qualified,clones,rejected,mean,coverage,lineages:new Set(finals.map(a=>a.lineage)).size,maxPop,qualifiedEnd:finals.filter(a=>a.pass).length,eliteEnd:finals.filter(a=>a.elite).length};
}
export function compare(){const modes=['fresh','rank','diverse'];return Object.fromEntries(modes.map(mode=>{const rs=Array.from({length:256},(_,i)=>audit(193+7919*i,mode));const out={};for(const k of Object.keys(rs[0]))out[k]=rs.reduce((s,r)=>s+r[k],0)/rs.length;return [mode,out]}));}

import {pathToFileURL} from 'node:url';
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href)console.log(JSON.stringify(compare(),null,2));
