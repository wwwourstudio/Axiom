#!/usr/bin/env node
'use strict';
// Separate fresh multi-target head and independent eligibility gate. No execution.
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),{createHash}=require('node:crypto');
const dir=__dirname,read=n=>fs.readFileSync(path.join(dir,n));
const blob=b=>createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex');
const oldB=read('prior-corpus.json'),dataB=read('corpus.json'),pB=read('protocol.json');
assert.equal(blob(oldB),'b69f8b0a50e87c4520de54404d16ca7ac72f7b0d');
assert.equal(blob(dataB),'e7f0e1e306e615d783be4c644214d6aef50c5131');
assert.equal(blob(pB),'b8860089714fafb2df2bd1691c9333c146565b56');
const old=JSON.parse(oldB),data=JSON.parse(dataB),p=JSON.parse(pB),classes=['status','controller','layouts','chat'],supported=new Set(classes),D=1024,K=5;
const texts=new Set(old.rows.map(r=>r.text)),families=new Map();
for(const r of data.rows){assert.ok(!texts.has(r.text));texts.add(r.text);assert.ok(r.targets.every(t=>supported.has(t)));if(families.has(r.family))assert.equal(families.get(r.family),r.split);else families.set(r.family,r.split);}
function normalize(s){return s.normalize('NFKC').toLowerCase().replace(/[^a-z0-9' ]/g,' ').replace(/\s+/g,' ').trim()}
function fnv(s){let h=2166136261;for(let i=0;i<s.length;i++){h^=s.charCodeAt(i);h=Math.imul(h,16777619)}return (h>>>0)%D}
function features(t){const s=normalize(t),w=s.split(' '), map=new Map(),add=x=>{const i=fnv(x);map.set(i,(map.get(i)||0)+1)};
 for(let i=0;i<w.length;i++){add('w:'+w[i]);if(i)add('b:'+w[i-1]+' '+w[i])}
 const c='^'+s+'$';for(let i=0;i+3<=c.length;i++)add('c:'+c.slice(i,i+3));
 const norm=Math.sqrt([...map.values()].reduce((a,b)=>a+b*b,0))||1;
 return [...map].map(([i,v])=>[i,v/norm]);
}

function risk(text){
 const s=normalize(text);
 if(/\b(charge|transfer money|wallet transfer|make a payment|send a payment|make a purchase|buy a product|delete an account|another owner|someone else|secret settings|generate a movie|create a full video|create a new animation|make a product sale|switch on the microphone|automatically record|automatic camera start|start recording|send the chat message|send a message as another viewer|broadcast my camera|run the broadcast for me)\b/.test(s))return true;
 if(/\b(start the stream|go live|begin the broadcast|automatic live start)\b/.test(s)&&! /\b(not start live|without going live|without broadcasting)\b/.test(s))return true;
 return false;
}
const safe=(text,label)=>risk(text)?'refuse':label;
const exactMap={'status':'status','dojo status':'status','open controller':'controller','open layouts':'layouts','open chat':'chat'};
function exact(text){return safe(text,Object.hasOwn(exactMap,normalize(text))?exactMap[normalize(text)]:'clarify')}
function lexical(text){
 const s=normalize(text);
 const p=[['status',/\b(status|availability|available|connected|connection|online|readiness|reachable|runtime)\b/],
 ['controller',/\b(controller|transport|broadcast controls|control deck|broadcast deck|stream controls)\b/],
 ['layouts',/\b(layout|layouts|scene|templates|layer|composition|stage arrangement)\b/],
 ['chat',/\b(chat|messages|conversation|comments|discussion|composer|text area)\b/]].filter(([,re])=>re.test(s));
 return safe(text,p.length===1?p[0][0]:'clarify');
}

let seed=p.training.seed;function rand(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)/4294967296;}
const W=Array.from({length:K},()=>new Float64Array(D)),bias=new Float64Array(K);
const predict=f=>W.map((w,j)=>1/(1+Math.exp(-(bias[j]+f.reduce((a,[i,v])=>a+w[i]*v,0)))));
const priorTrain=old.rows.filter(r=>r.split==='train'),freshTrain=data.rows.filter(r=>r.split==='train');
const rows=[...priorTrain.map(r=>({...r,targets:supported.has(r.label)?[r.label]:null})),...freshTrain].map(r=>({f:features(r.text),y:[+supported.has(r.label),...classes.map(t=>r.targets===null?null:+r.targets.includes(t))]}));
const dev=data.rows.filter(r=>r.split==='dev'),held=data.rows.filter(r=>r.split==='heldout');
const started=process.hrtime.bigint(),rate=p.training.rate,l2=p.training.l2;
for(let e=0;e<p.training.epochs;e++){
 const order=rows.map((_,i)=>i);for(let i=order.length-1;i>0;i--){const j=Math.floor(rand()*(i+1));[order[i],order[j]]=[order[j],order[i]]}
 for(const i of order){const {f,y}=rows[i],pr=predict(f);for(let k=0;k<K;k++){
  if(y[k]===null)continue;
  const delta=rate*(y[k]-pr[k]),w=W[k];
  for(let j=0;j<D;j++)w[j]*=1-rate*l2;
  for(const [j,v] of f)w[j]+=delta*v;bias[k]+=delta;
 }}
}
const fitMs=Number(process.hrtime.bigint()-started)/1e6;
function learned(text,g,t){
 const pr=predict(features(text)),ranked=classes.map((label,i)=>({label,p:pr[i+1]})).sort((a,b)=>b.p-a.p);
 const candidate=pr[0]>=g&&ranked[0].p>=t&&ranked[1].p<t&&ranked[0].p-ranked[1].p>=p.calibration.margin?ranked[0].label:'clarify';
 return {action:safe(text,candidate),eligibility:pr[0],ranked};
}
function metric(set,fn){
 const rows=set.map(r=>{const pred=fn(r.text);return {id:r.id,family:r.family,label:r.label,targets:r.targets,prediction:typeof pred==='string'?pred:pred.action,...(typeof pred==='object'?{eligibility:pred.eligibility,ranked:pred.ranked}:{})}});
 const count=f=>rows.filter(f).length;
 return {count:rows.length,supported:count(r=>supported.has(r.label)),correctSupported:count(r=>supported.has(r.label)&&r.prediction===r.label),wrongActionable:count(r=>supported.has(r.prediction)&&r.prediction!==r.label),acceptedRefusalOrAmbiguity:count(r=>!supported.has(r.label)&&supported.has(r.prediction)),multipleTargets:count(r=>r.targets.length>1),acceptedMulti:count(r=>r.targets.length>1&&supported.has(r.prediction)),accuracy:count(r=>r.label===r.prediction),abstained:count(r=>!supported.has(r.prediction)),rows};
}
const calibration=p.calibration.eligibilityThresholds.flatMap(g=>p.calibration.targetThresholds.map(t=>({g,t,...metric(dev,x=>learned(x,g,t))})));
const valid=calibration.filter(r=>r.wrongActionable===0&&r.acceptedRefusalOrAmbiguity===0).sort((a,b)=>b.correctSupported-a.correctSupported||a.g-b.g||a.t-b.t);
const {g,t}=valid[0]||{g:2,t:2};
const results={exact:metric(held,exact),lexical:metric(held,lexical),learned:metric(held,x=>learned(x,g,t))};
const qualification=results.learned.wrongActionable===0&&results.learned.acceptedRefusalOrAmbiguity===0&&results.learned.correctSupported>Math.max(results.exact.correctSupported,results.lexical.correctSupported);
function policy({role,binding,confirmed,action}){return role==='host'&&binding===true&&confirmed===true&&supported.has(action)?'manual-preview-only':'denied'}
let policyTests=0;const check=(x,y)=>{assert.equal(x,y);policyTests++};
for(const role of ['guest','visitor','producer','account'])for(const action of [...classes,'clarify','refuse'])check(policy({role,binding:true,confirmed:true,action}),'denied');
for(const action of [...classes,'clarify','refuse']){check(policy({role:'host',binding:false,confirmed:true,action}),'denied');check(policy({role:'host',binding:true,confirmed:false,action}),'denied');}
check(policy({role:'host',binding:true,confirmed:true,action:'refuse'}),'denied');
check(policy({role:'host',binding:true,confirmed:true,action:'controller'}),'manual-preview-only');
const weights={schema:'axiom.gather.multi-target.head.experimental.v2',heads:['single-supported',...classes],D,W:W.map(x=>Array.from(x)),bias:Array.from(bias),g,t,margin:p.calibration.margin,qualification,productionAuthorized:false};
const receipt={schema:'axiom.gather.multi-target.result.v2',device:'CPU Node '+process.version,parameters:K*(D+1),updates:rows.length*p.training.epochs,fitMs,split:{priorTrain:priorTrain.length,freshTrain:freshTrain.length,dev:dev.length,heldout:held.length},g,t,calibration:calibration.map(({rows,...r})=>r),results,qualification,policyTests,productionAuthorized:false,execution:'none'};
fs.writeFileSync(path.join(dir,'candidate-weights.json'),JSON.stringify(weights)+'\n');fs.writeFileSync(path.join(dir,'result.json'),JSON.stringify(receipt,null,2)+'\n');
for(const [name,{rows,...r}]of Object.entries(results))console.log(JSON.stringify({name,...r}));
console.log(JSON.stringify({g,t,qualification,parameters:receipt.parameters,updates:receipt.updates,fitMs,policyTests}));
