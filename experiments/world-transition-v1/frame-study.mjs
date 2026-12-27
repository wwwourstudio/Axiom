// A separate ORIGINAL 2D action-conditioned frame transition research fixture.
// Inputs/outputs are deterministic synthetic 32×32 RGB rasters, no 3D assets.
import {trainPredictor,evaluatePredictor} from '../../src/teacher.mjs';
import {createHash} from 'node:crypto';
import {writeFileSync,readFileSync} from 'node:fs';
import assert from 'node:assert/strict';
const SIZE=8,PIX=4,W=SIZE*PIX,H=W;
const FLOOR=[29,41,55],WALL=[116,77,83],MARKER=[108,231,245];
const ACTIONS=[[-1,0],[0,-1],[1,0]]; // left/up/right, no diagonal
const seedRng=seed=>()=>{seed=(1664525*seed+1013904223)>>>0;return seed/4294967296;};
const hash=x=>createHash('sha256').update(typeof x==='string'?x:JSON.stringify(x)).digest('hex');
assert.equal(hash(readFileSync(new URL('../../src/teacher.mjs',import.meta.url),'utf8')),'d49a0e0421409cc17a394aba5809d5b13eeae666a76aaecccc3e958d2656e03a');
function world(seed){const rng=seedRng(seed);return Array.from({length:64},(_,i)=>rng()<.22?1:0);}
const good=(x,y)=>Number.isInteger(x)&&Number.isInteger(y)&&x>=0&&x<SIZE&&y>=0&&y<SIZE;
function paint(frame,x,y,color){for(let yy=y*PIX;yy<(y+1)*PIX;yy++)for(let xx=x*PIX;xx<(x+1)*PIX;xx++){const i=(yy*W+xx)*3;frame.set(color,i)}}
function render(map,x,y){assert(good(x,y)&&map[y*SIZE+x]===0);const frame=new Uint8Array(W*H*3);for(let yy=0;yy<SIZE;yy++)for(let xx=0;xx<SIZE;xx++)paint(frame,xx,yy,map[yy*SIZE+xx]?WALL:FLOOR);paint(frame,x,y,MARKER);return frame}
function cell(frame,x,y){if(!good(x,y))return null;const i=(y*PIX*W+x*PIX)*3;return [frame[i],frame[i+1],frame[i+2]];}
const same=(a,b)=>a!==null&&a.every((v,i)=>v===b[i]);
function parse(frame){
 if(!(frame instanceof Uint8Array)||frame.length!==W*H*3)return null;
 let pos=null;const map=[];
 for(let y=0;y<SIZE;y++)for(let x=0;x<SIZE;x++){
  const color=cell(frame,x,y);let value;
  if(same(color,MARKER)){if(pos)return null;pos={x,y};value=0;}
  else if(same(color,FLOOR))value=0;else if(same(color,WALL))value=1;else return null;
  // Validate complete cell, not only sampled pixel, so malformed frame abstains.
  for(let yy=y*PIX;yy<(y+1)*PIX;yy++)for(let xx=x*PIX;xx<(x+1)*PIX;xx++){const i=(yy*W+xx)*3;if(frame[i]!==color[0]||frame[i+1]!==color[1]||frame[i+2]!==color[2])return null}
  map.push(value);
 }
 return pos?{...pos,map}:null;
}
function encodeObservation(frame,a){
 const state=parse(frame);if(!state||!Number.isInteger(a)||a<0||a>2)return null;
 const [dx,dy]=ACTIONS[a],nx=state.x+dx,ny=state.y+dy;
 const open=+(good(nx,ny)&&state.map[ny*SIZE+nx]===0);
 // Fixed handcrafted encoder from observed image cells, not a learned encoder.
 return {before:[state.x/7,state.y/7,open,1-open],action:[+(a===0),+(a===1),+(a===2)]};
}
function oracle(frame,a){
 const state=parse(frame);if(!state||!Number.isInteger(a)||a<0||a>2)return null;
 const [dx,dy]=ACTIONS[a],nx=state.x+dx,ny=state.y+dy;
 const open=+(good(nx,ny)&&state.map[ny*SIZE+nx]===0);
 const x=open?nx:state.x,y=open?ny:state.y;
 return {image:render(state.map,x,y),after:[(x-state.x+1)/2,(y-state.y+1)/2,open,1-open],x,y,open};
}
function fixture(seed){
 const map=world(seed),rng=seedRng(seed^0x08ab);
 const open=map.map((v,i)=>v===0?i:-1).filter(i=>i>=0);
 return Array.from({length:10},()=>open[Math.floor(rng()*open.length)]).flatMap(i=>[0,1,2].map(a=>{const f=render(map,i%SIZE,Math.floor(i/SIZE)),o=oracle(f,a);return {seed,frame:f,action:a,lesson:{source:'synthetic-test',...encodeObservation(f,a),after:o.after}}}));
}
const cohorts={train:Array.from({length:80},(_,i)=>13001+i),development:Array.from({length:20},(_,i)=>15001+i),holdout:Array.from({length:32},(_,i)=>17001+i),fresh:Array.from({length:32},(_,i)=>19001+i)};
assert.equal(new Set(Object.values(cohorts).flat()).size,164);
const rows=Object.fromEntries(Object.entries(cohorts).map(([k,seeds])=>[k,seeds.flatMap(fixture)]));
const cfg={synthetic:true,seed:1234,epochs:100,learningRate:.025};
const model=trainPredictor(rows.train.map(r=>r.lesson),rows.development.map(r=>r.lesson),cfg);
assert.equal(model.eligibleForRelease,false);
const encode=x=>[(x[0]+x[1])/2,(x[0]-x[1]+1)/2,(x[2]+x[3])/2,(x[2]-x[3]+1)/2];
const decode=z=>[z[0]+z[1]-.5,z[0]-z[1]+.5,z[2]+z[3]-.5,z[2]-z[3]+.5];
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
function init(seed){const rng=seedRng(seed),rand=()=>.2*(rng()-.5);return{w:Array.from({length:8},()=>Array.from({length:7},rand)),b:Array(8).fill(0),v:Array.from({length:4},()=>Array.from({length:8},rand)),c:Array(4).fill(.5)}}
function predict(m,record){const inp=[...encode(record.before),...record.action],h=m.w.map((w,i)=>Math.tanh(dot(w,inp)+m.b[i]));return decode(m.v.map((w,i)=>dot(w,h)+m.c[i]))}
function propose(m,frame,a){
 const obs=encodeObservation(frame,a),state=parse(frame);if(!obs||!state)return null;
 const s=predict(m,obs);if(!s.every(Number.isFinite))return null;
 // Predeclared quantization and strict ambiguity tolerance. Never repair.
 const dx=Math.round(s[0]*2-1),dy=Math.round(s[1]*2-1),move=Math.round(s[2]),blocked=Math.round(s[3]);
 if(Math.abs((s[0]*2-1)-dx)>.24||Math.abs((s[1]*2-1)-dy)>.24||Math.abs(s[2]-move)>.24||Math.abs(s[3]-blocked)>.24||
   Math.abs(dx)+Math.abs(dy)>1||!([0,1].includes(move)&&[0,1].includes(blocked))||move+blocked!==1||(move===0&&(dx!==0||dy!==0))||(move===1&&Math.abs(dx)+Math.abs(dy)!==1))return null;
 const nx=state.x+dx,ny=state.y+dy;if(!good(nx,ny)||state.map[ny*SIZE+nx]!==0)return null;
 // Fixed raster decoder; only the latent transition is learned.
 return {image:render(state.map,nx,ny),dx,dy,move,blocked};
}
const eq=(a,b)=>a.length===b.length&&a.every((v,i)=>v===b[i]);
function pixelMse(a,b){let s=0;for(let i=0;i<a.length;i++)s+=(a[i]-b[i])**2/(255*255);return s/a.length}
function evaluate(m,items){
 let exact=0,proposed=0,abstain=0,wrong=0,guardAccepted=0,wrongAccepted=0,persistenceExact=0,continuity=0,pixelSum=0,persistenceSum=0,admittedMse=0;
 for(const r of items){const o=oracle(r.frame,r.action),candidate=propose(m,r.frame,r.action);persistenceSum+=pixelMse(r.frame,o.image);if(eq(r.frame,o.image))persistenceExact++;
  if(!candidate){abstain++;pixelSum+=pixelMse(r.frame,o.image);continue} // explicit fallback for scoring only, not admitted execution
  proposed++;if(parse(candidate.image))continuity++;const error=pixelMse(candidate.image,o.image);pixelSum+=error;
  // Exact deterministic frame verification: no model-driven state change.
  if(eq(candidate.image,o.image)){exact++;guardAccepted++;admittedMse+=error;}else wrong++;
 }
 return {n:items.length,proposed,abstain,exact,wrong,guardAccepted,wrongAccepted,continuity,persistenceExact,persistenceMse:persistenceSum/items.length,allRowsMseIfAbstainUsesPersistence:pixelSum/items.length,acceptedMse:guardAccepted?admittedMse/guardAccepted:null};
}
function rollout(m,seeds){
 let full=0,steps=0,exactSteps=0,abstentions=0,wrong=0;
 for(const seed of seeds){const map=world(seed),idx=map.indexOf(0),rng=seedRng(seed^0x77);let actual=render(map,idx%SIZE,Math.floor(idx/SIZE)),predicted=actual,complete=true;
  for(let step=0;step<24;step++){const a=Math.floor(rng()*3);steps++;const o=oracle(actual,a);const p=propose(m,predicted,a);
   if(!p){abstentions++;complete=false;break}if(!eq(p.image,o.image)){wrong++;complete=false;break}
   exactSteps++;actual=o.image;predicted=p.image;
  }if(complete)full++;
 }
 return {worlds:seeds.length,full24StepSequences:full,attemptedSteps:steps,exactSteps,abstentions,wrong};
}
const metrics={};
for(const split of ['development','holdout','fresh']){
 const items=rows[split],lessons=items.map(r=>r.lesson);
 metrics[split]={initialLatent:evaluatePredictor(init(cfg.seed),lessons,{synthetic:true}),trainedLatent:evaluatePredictor(model.model,lessons,{synthetic:true}),initialFrames:evaluate(init(cfg.seed),items),trainedFrames:evaluate(model.model,items),rollout:rollout(model.model,cohorts[split])};
}
assert.equal(metrics.fresh.trainedFrames.wrongAccepted,0);
const ex=rows.fresh.find(r=>oracle(r.frame,r.action).open===1);
const pred=propose(model.model,ex.frame,ex.action),truth=oracle(ex.frame,ex.action);
const malformed=ex.frame.slice();malformed[0]^=255;assert.equal(propose(model.model,malformed,ex.action),null);assert.equal(propose(model.model,ex.frame,3),null);
const out={kind:'original-synthetic-2d-frame-latent-transition',teacherSha256:'d49a0e0421409cc17a394aba5809d5b13eeae666a76aaecccc3e958d2656e03a',teacherGitBlob:'39e35f637896057ed6af8025d55e915fec3dd50f',config:cfg,counts:Object.fromEntries(Object.entries(rows).map(([k,v])=>[k,v.length])),seedCohorts:cohorts,selectedEpoch:model.selectedEpoch,modelSha256:model.modelSha256,metrics,note:'Actual model learns narrow latent action transition; fixed image encoder and deterministic raster decoder. No learned raw-pixel encoder/decoder, photoreal video, real assets, general world model, or live integration.'};
writeFileSync('frame-results.json',JSON.stringify(out,null,2));
writeFileSync('frame-model.json',JSON.stringify(model.model));
writeFileSync('frame-example.json',JSON.stringify({width:W,height:H,action:ex.action,prior:Array.from(ex.frame),teacher:Array.from(truth.image),predicted:pred?Array.from(pred.image):null}));
console.log(JSON.stringify({...out,seedCohorts:undefined},null,2));
