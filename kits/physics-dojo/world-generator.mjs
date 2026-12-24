// Uncle Ted. Candidate curriculum generator: evidence-guided bounded recipes,
// not a promoted autonomous teacher or arbitrary code generator.
import {sceneKinds,PHYSICS_BOUNDS,checkedPhysics} from './dojo-scene.mjs';
const valid=x=>typeof x==='number'&&Number.isFinite(x);
export function proposeWorlds({seed=1,studentEvidence=[],recentKinds=[],count=6}={}){
 if(!Number.isSafeInteger(seed)||!Number.isSafeInteger(count)||count<1||count>11||!Array.isArray(studentEvidence)||!Array.isArray(recentKinds)||studentEvidence.length>10000||recentKinds.length>10000)throw Error('invalid curriculum request');
 let x=seed>>>0;const r=()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296};
 const stats=Object.fromEntries(sceneKinds.map(k=>[k,{n:0,error:0,uncertain:0}]));
 for(const e of studentEvidence){if(!e||e.split!=='train'||e.verified!==true||!sceneKinds.includes(e.kind)||!valid(e.error)||e.error<0||e.error>1e6)continue;
  const a=stats[e.kind];a.n++;a.error+=Math.min(e.error,100);a.uncertain+=e.missing===true?1:0;
 }
 const scores=sceneKinds.map(kind=>{const s=stats[kind],recent=recentKinds.filter(k=>k===kind).length,unc=s.n?s.uncertain/s.n:1;return {kind,score:(s.n?s.error/s.n:2)+.8*unc+.5/(1+s.n)-.8*recent,reason:s.n?'verified training difficulty and coverage':'under-observed family'}});
 const selected=[];
 // At least one exploration family if available, then high measured difficulty.
 const unseen=scores.filter(t=>stats[t.kind].n===0).sort((a,b)=>b.score-a.score);
 if(unseen.length)selected.push(unseen[0]);
 for(const t of scores.slice().sort((a,b)=>b.score-a.score)){if(selected.length>=count)break;if(!selected.some(v=>v.kind===t.kind))selected.push(t)}
 return selected.slice(0,count).map(t=>{
  const physics={};for(const [key,[lo,hi]] of Object.entries(PHYSICS_BOUNDS[t.kind]))physics[key]=lo+(hi-lo)*r();
  return {version:'dojo-world-recipe-v1',kind:t.kind,seed:Math.floor(r()*0x7fffffff),physics:checkedPhysics(t.kind,physics),camera:{azimuth:r()*2*Math.PI,elevation:.15+.35*r(),distance:3+2*r()},reason:t.reason,teacherScore:t.score};
 });
}
