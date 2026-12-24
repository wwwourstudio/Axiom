// Axiom direct compiler-cost learner; single existing JEPA teacher remains frozen.
// Author: Uncle Ted. Real measured native action outcomes, no simulated success.
// Train on prior train families only; fresh dev selects abstention threshold;
// fresh test is never used for fitting, threshold selection, or model promotion.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
import {actions,validateCoreLessonReadout as validateTrain} from './core-search-lessons.mjs';
import {validateCoreLessonReadout as validateFresh} from './core-cost-exam.mjs';
const TRAIN_SHA='d100a772ebc3b4bcb26ab2aa3e63be9fd17d40062d4f7da7c5130878509cd95e';
const OLD_MODEL_SHA='8c859cd0bfc51068615fc639a3109e662a0752285d482763d6a948d50d4f79ad';
const OLD_READOUT_SHA='86cf839a9b1764f1c0cb0a21fbb3ec59a8b5ba66593cd720d60bc5219b4cdc70';
export const PORTFOLIO=Object.freeze(['simp','exact?','grind','rfl','decide','intros; omega','simp_all; omega']);
const F=64,EPOCHS=120,N=24,thresholds=[0,.05,.10,.20,.35,null];
const sha=s=>createHash('sha256').update(s).digest('hex'),avg=a=>a.reduce((x,y)=>x+y,0)/Math.max(1,a.length),dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
function rng(seed){let x=seed>>>0;return ()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};}
const orderWith=a=>a===PORTFOLIO[0]?PORTFOLIO:[a,...PORTFOLIO.filter(x=>x!==a)];
function features(s,bins=F){
 const f=Array(bins).fill(0);s=s.toLowerCase();
 for(let i=0;i<s.length-2;i++){let h=2166136261;for(const c of s.slice(i,i+3))h=Math.imul(h^c.charCodeAt(0),16777619);f[(h>>>0)%bins]++;}
 const n=Math.max(1,Math.sqrt(f.reduce((a,b)=>a+b*b,0)));return f.map(x=>x/n);
}
function evalTask(task,order){
 const lookup=new Map(task.attempts.map(a=>[a.tactic,a]));let ms=0,attempts=0,solved=0;
 for(const tactic of order){const a=lookup.get(tactic);if(!a)throw Error('Missing action');ms+=a.ms;attempts++;if(a.status==='verified'){solved=1;break;}}
 return {id:task.id,first:Number(lookup.get(order[0]).status==='verified'),solved,attempts,ms,chosen:order[0]};
}
function trainTargets(rows){
 return rows.filter(r=>r.split==='train'&&r.admitted&&r.attempts.every(x=>x.status!=='unavailable')).map(r=>{
  const baseline=evalTask(r,PORTFOLIO);
  const target=actions.map(a=>{const alt=evalTask(r,orderWith(a));return Math.max(-4,Math.min(1,(baseline.ms-alt.ms)/Math.max(1,baseline.ms)));});
  return {f:features(r.statement),target};
 });
}
function fit(train,seed){
 const r=rng(seed),w=actions.map(()=>Array.from({length:F},()=>.06*(r()-.5))),b=actions.map(()=>0);
 for(let epoch=0;epoch<EPOCHS;epoch++){
  const order=train.map((_,i)=>i);for(let i=order.length-1;i>0;i--){const j=Math.floor(r()*(i+1));[order[i],order[j]]=[order[j],order[i]];}
  for(const i of order){const x=train[i];for(let a=0;a<actions.length;a++){
   const err=dot(w[a],x.f)+b[a]-x.target[a];
   for(let k=0;k<F;k++)w[a][k]-=.035*(err*x.f[k]+.012*w[a][k]);
   b[a]-=.035*err;
  }}
 }
 return {w,b};
}
function choice(m,statement,threshold){
 if(threshold===null)return PORTFOLIO;
 const f=features(statement),score=actions.map((a,i)=>({a,v:dot(m.w[i],f)+m.b[i]})).filter(x=>x.a!==PORTFOLIO[0]).sort((a,b)=>b.v-a.v||actions.indexOf(a.a)-actions.indexOf(b.a));
 return score[0].v>threshold?orderWith(score[0].a):PORTFOLIO;
}

/** Local candidate policy: rank fixed allowed actions from text only. Never
 * executes arbitrary Lean or treats a predicted action as a verified proof. */
export function predictCostOrder(checkpoint,statement){
 if(checkpoint?.version!=='axiom-cost-aware-learner-v1-experimental'||checkpoint.featureBins!==F||
    JSON.stringify(checkpoint.actions)!==JSON.stringify(actions)||JSON.stringify(checkpoint.portfolio)!==JSON.stringify(PORTFOLIO)||
    !thresholds.includes(checkpoint.threshold)||typeof statement!=='string'||statement.length>12000||
    !Array.isArray(checkpoint.weights?.w)||checkpoint.weights.w.length!==actions.length||
    checkpoint.weights.w.some(w=>!Array.isArray(w)||w.length!==F||w.some(v=>!Number.isFinite(v)))||
    !Array.isArray(checkpoint.weights?.b)||checkpoint.weights.b.length!==actions.length||checkpoint.weights.b.some(v=>!Number.isFinite(v)))throw Error('Invalid cost learner checkpoint');
 return [...choice(checkpoint.weights,statement,checkpoint.threshold)];
}

function oldOrder(statement,model,costs){
 const f=features(statement,32),w=model.student;
 return actions.slice().sort((a,b)=>{
  const score=x=>{const i=actions.indexOf(x),z=dot(w.slice(32*i,32*(i+1)),f);return (1/(1+Math.exp(-Math.max(-50,Math.min(50,z)))))/costs[i];};
  return score(b)-score(a)||actions.indexOf(a)-actions.indexOf(b);
 });
}
function summarize(rows){return {first:rows.reduce((s,r)=>s+r.first,0),solved:rows.reduce((s,r)=>s+r.solved,0),attempts:rows.reduce((s,r)=>s+r.attempts,0),cachedMs:rows.reduce((s,r)=>s+r.ms,0)};}
function meanSummary(a){return Object.fromEntries(['first','solved','attempts','cachedMs'].map(k=>[k,avg(a.map(x=>x[k]))]));}
export function experiment(raw,trainRaw,freshRaw,oldRaw,oldReadoutRaw){
 // Independently pin the actual earlier corpus and frozen existing learner.
 if(sha(trainRaw)!==TRAIN_SHA||sha(oldRaw)!==OLD_MODEL_SHA||sha(oldReadoutRaw)!==OLD_READOUT_SHA)throw Error('Prior evidence digest mismatch');
 const tr=validateTrain(raw,JSON.parse(trainRaw)),fresh=validateFresh(raw,JSON.parse(freshRaw)),old=JSON.parse(oldRaw),previous=JSON.parse(oldReadoutRaw);
 if(!Array.isArray(old.student)||old.student.length!==actions.length*32||old.student.some(x=>!Number.isFinite(x)))throw Error('Frozen student invalid');
 const train=trainTargets(tr);if(train.length!==30)throw Error('Training action coverage incomplete');
 const begin=performance.now(),models=Array.from({length:N},(_,i)=>fit(train,12001+i*733)),trainMs=performance.now()-begin;
 const dev=fresh.filter(r=>r.admitted&&r.split==='dev');
 if(dev.length!==6)throw Error('Incomplete fresh dev');
 const baseDev=summarize(dev.map(r=>evalTask(r,PORTFOLIO)));
 const devChoices=thresholds.map(threshold=>{
  const scores=models.map(m=>summarize(dev.map(r=>evalTask(r,choice(m,r.statement,threshold)))));
  return {threshold,...meanSummary(scores)};
 });
 const chosen=devChoices.filter(x=>x.solved>=baseDev.solved).sort((a,b)=>a.cachedMs-b.cachedMs||(b.threshold??Infinity)-(a.threshold??Infinity))[0];
 const threshold=chosen.threshold;
 const staticDevChoices=PORTFOLIO.map(a=>({action:a,...summarize(dev.map(r=>evalTask(r,orderWith(a))))}));
 const bestStaticDev=staticDevChoices.filter(x=>x.solved>=baseDev.solved).sort((a,b)=>a.cachedMs-b.cachedMs||PORTFOLIO.indexOf(a.action)-PORTFOLIO.indexOf(b.action))[0];
 // Only now inspect held-out outcomes. Weights and threshold are already frozen.
 const test=fresh.filter(r=>r.admitted&&r.split==='test');
 if(test.length!==18)throw Error('Incomplete fresh test');
 const fixedTasks=test.map(r=>evalTask(r,PORTFOLIO)),fixed=summarize(fixedTasks);
 const exactFirst=summarize(test.map(r=>evalTask(r,orderWith('exact?'))));
 const bestStatic=summarize(test.map(r=>evalTask(r,orderWith(bestStaticDev.action))));
 const previousLearner=summarize(test.map(r=>evalTask(r,oldOrder(r.statement,old,previous.costs))));
 const beginEval=performance.now(),perSeed=models.map(m=>test.map(r=>evalTask(r,choice(m,r.statement,threshold)))),evalMs=performance.now()-beginEval;
 const candidate=meanSummary(perSeed.map(summarize));
 const delta=test.map((r,i)=>fixedTasks[i].ms-avg(perSeed.map(run=>run[i].ms)));
 const mean=avg(delta),sd=Math.sqrt(delta.reduce((n,x)=>n+(x-mean)**2,0)/(delta.length-1));
 const actionsSelected=Object.fromEntries(actions.map(a=>[a,perSeed.flat().filter(r=>r.chosen===a).length]));
 const checkpoint={version:'axiom-cost-aware-learner-v1-experimental',seed:12001,featureBins:F,threshold,actions,portfolio:PORTFOLIO,weights:models[0],trainDataSha256:TRAIN_SHA,frozenTeacherSha256:OLD_MODEL_SHA,freshDataSha256:sha(freshRaw)};
 return {trainTasks:train.length,seeds:N,epochs:EPOCHS,gradientUpdates:N*EPOCHS*train.length*actions.length,trainingMs:trainMs,evaluationMs:evalMs,baseDev,devChoices,staticDevChoices,bestStaticDev,threshold,fixed,exactFirst,bestStatic,previousLearner,candidate,firstSeed:summarize(perSeed[0]),actionsSelected,perTaskMeanSavingsMs:delta,approx95TaskSavingsIntervalMs:[mean-2.110*sd/Math.sqrt(delta.length),mean+2.110*sd/Math.sqrt(delta.length)],meanSavingsPerTaskMs:mean,freshDataSha256:sha(freshRaw),checkpoint};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){
 const args=process.argv.slice(2),defaults=['corpus/lean-core-4.37-rc2-sample.jsonl','corpus/math-school-core-search-v1.json','corpus/math-school-core-cost-exam-v1.json','models/math-school-v1/core-search-two-class-teacher.json','models/math-school-v1/core-search-two-class-readout.json'];
 console.log(JSON.stringify(experiment(...defaults.map((p,i)=>fs.readFileSync(args[i]||p,'utf8'))),null,2));
}
