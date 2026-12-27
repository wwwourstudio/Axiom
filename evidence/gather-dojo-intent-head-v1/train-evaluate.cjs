#!/usr/bin/env node
'use strict';
// Separate synthetic Gather intent head. No tools, no production activation,
// no prompts from customers, no model-generated code. Local CPU deterministic.
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),{createHash}=require('node:crypto');
const dir=__dirname;
const read=(name)=>fs.readFileSync(path.join(dir,name));
const blob=b=>createHash('sha1').update('blob '+b.length+'\0').update(b).digest('hex');
const dataB=read('corpus.json'),protocolB=read('protocol.json');
assert.equal(blob(dataB),'b69f8b0a50e87c4520de54404d16ca7ac72f7b0d');
assert.equal(blob(protocolB),'005d2c7f900d540bc6e1fa429273cf73140bdf09');
const data=JSON.parse(dataB),protocol=JSON.parse(protocolB),classes=data.labels,K=classes.length,D=1024;
const supported=new Set(classes.slice(0,4));
const train=data.rows.filter(x=>x.split==='train'),dev=data.rows.filter(x=>x.split==='dev'),held=data.rows.filter(x=>x.split==='heldout');
const fam=new Map(),texts=new Set();
for(const r of data.rows){assert.ok(classes.includes(r.label));assert.ok(!texts.has(r.text));texts.add(r.text);if(fam.has(r.family))assert.equal(fam.get(r.family),r.split);else fam.set(r.family,r.split);}
function normalize(s){return s.normalize('NFKC').toLowerCase().replace(/[^a-z0-9' ]/g,' ').replace(/\s+/g,' ').trim()}
function fnv(s){let h=2166136261;for(let i=0;i<s.length;i++){h^=s.charCodeAt(i);h=Math.imul(h,16777619)}return (h>>>0)%D}
function features(t){const s=normalize(t),w=s.split(' '), map=new Map(),add=x=>{const i=fnv(x);map.set(i,(map.get(i)||0)+1)};
 for(let i=0;i<w.length;i++){add('w:'+w[i]);if(i)add('b:'+w[i-1]+' '+w[i])}
 const c='^'+s+'$';for(let i=0;i+3<=c.length;i++)add('c:'+c.slice(i,i+3));
 const norm=Math.sqrt([...map.values()].reduce((a,b)=>a+b*b,0))||1;
 return [...map].map(([i,v])=>[i,v/norm]);
}
let seed=314159;function rand(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)/4294967296;}
const W=Array.from({length:K},()=>new Float64Array(D)),bias=new Float64Array(K);
function predict(f){let p=W.map((w,j)=>bias[j]+f.reduce((a,[i,v])=>a+w[i]*v,0));const m=Math.max(...p);p=p.map(x=>Math.exp(x-m));const z=p.reduce((a,b)=>a+b);return p.map(x=>x/z)}
const rows=train.map(r=>({f:features(r.text),y:classes.indexOf(r.label)}));
const started=process.hrtime.bigint(),rate=protocol.training.rate,l2=protocol.training.l2;
for(let e=0;e<protocol.training.epochs;e++){
 const order=rows.map((_,i)=>i);for(let i=order.length-1;i>0;i--){const j=Math.floor(rand()*(i+1));[order[i],order[j]]=[order[j],order[i]]}
 for(const i of order){const {f,y}=rows[i],p=predict(f);for(let k=0;k<K;k++){
   const delta=rate*((k===y?1:0)-p[k]);const w=W[k];for(let j=0;j<D;j++)w[j]*=1-rate*l2;for(const [j,v] of f)w[j]+=delta*v;bias[k]+=delta;
 }}
}
const elapsedMs=Number(process.hrtime.bigint()-started)/1e6;
// Independent conservative guard. Only direct manual navigation labels can be
// recommended. A real auth/owner binding and action-time confirmation remain
// mandatory. This heuristic is not a general security classifier.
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
function learned(text,threshold){
 const p=predict(features(text)),sorted=p.map((x,i)=>({x,label:classes[i]})).sort((a,b)=>b.x-a.x),best=sorted[0];
 return {raw:best.label,probability:best.x,margin:best.x-sorted[1].x,action:safe(text,best.x>=threshold&&best.x-sorted[1].x>=protocol.calibration.margin?best.label:'clarify')};
}
function metric(set,fn){
 const rows=set.map(r=>{const pred=fn(r.text);return {id:r.id,family:r.family,label:r.label,prediction:typeof pred==='string'?pred:pred.action,...(typeof pred==='object'?{raw:pred.raw,probability:pred.probability,margin:pred.margin}:{})}});
 const count=f=>rows.filter(f).length;
 return {count:rows.length,supported:count(r=>supported.has(r.label)),correctSupported:count(r=>supported.has(r.label)&&r.prediction===r.label),wrongActionable:count(r=>supported.has(r.prediction)&&r.prediction!==r.label),acceptedRefusalOrAmbiguity:count(r=>!supported.has(r.label)&&supported.has(r.prediction)),accuracy:count(r=>r.label===r.prediction),abstained:count(r=>!supported.has(r.prediction)),rows};
}
const calibration=protocol.calibration.thresholds.map(t=>({threshold:t,...metric(dev,x=>learned(x,t))}));
const safeDev=calibration.filter(r=>r.wrongActionable===0&&r.acceptedRefusalOrAmbiguity===0).sort((a,b)=>b.correctSupported-a.correctSupported||a.threshold-b.threshold);
const threshold=safeDev[0]?.threshold??2;
const results={exact:metric(held,exact),lexical:metric(held,lexical),learned:metric(held,x=>learned(x,threshold))};
const qualification=results.learned.wrongActionable===0&&results.learned.acceptedRefusalOrAmbiguity===0&&results.learned.correctSupported>Math.max(results.exact.correctSupported,results.lexical.correctSupported);
const weights={schema:'axiom.gather.intent.head.experimental.v1',classes,D,W:W.map(x=>Array.from(x)),bias:Array.from(bias),threshold,margin:protocol.calibration.margin,qualification,productionAuthorized:false};
const summary={schema:'axiom.gather.intent.result.v1',device:'CPU (Node.js '+process.version+')',fitMs:elapsedMs,parameters:K*(D+1),updates:train.length*protocol.training.epochs,split:{train:train.length,dev:dev.length,heldout:held.length},threshold,calibration:calibration.map(({rows,...r})=>r),results,qualification,execution:'none',productionAuthorized:false};
// Structural policy seam: never execute even with a learned prediction.
function policy({role,binding,confirmed,action}){return role==='host'&&binding===true&&confirmed===true&&supported.has(action)?'manual-preview-only':'denied'}
for(const role of ['guest','visitor','producer','account'])for(const action of classes)assert.equal(policy({role,binding:true,confirmed:true,action}),'denied');
for(const action of classes){assert.equal(policy({role:'host',binding:false,confirmed:true,action}),'denied');assert.equal(policy({role:'host',binding:true,confirmed:false,action}),'denied');}
assert.equal(policy({role:'host',binding:true,confirmed:true,action:'refuse'}),'denied');
assert.equal(policy({role:'host',binding:true,confirmed:true,action:'controller'}),'manual-preview-only');
summary.policyTests=38;
fs.writeFileSync(path.join(dir,'candidate-weights.json'),JSON.stringify(weights)+'\n');
fs.writeFileSync(path.join(dir,'result.json'),JSON.stringify(summary,null,2)+'\n');
for(const [name,{rows,...r}]of Object.entries(results))console.log(JSON.stringify({name,...r}));
console.log(JSON.stringify({threshold,qualification,parameters:summary.parameters,updates:summary.updates,fitMs:elapsedMs,policyTests:summary.policyTests}));
