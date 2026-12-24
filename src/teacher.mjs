import { createHash } from 'node:crypto';

// Small experimental JEPA-style latent predictor. The target encoder is fixed;
// learned target encoder/EMA and real Lean transition extraction remain later work.
// Only bounded numerical lesson metadata, never raw private files, enters here.
const D=4, A=3, H=8;
const hash = s=>typeof s==='string'&&/^[0-9a-f]{64}$/.test(s);
const vector=(xs,n)=>Array.isArray(xs)&&xs.length===n&&xs.every(x=>Number.isFinite(x)&&x>=0&&x<=1);
function validate(r,synthetic){
 if(!r||!vector(r.before,D)||!vector(r.after,D)||!vector(r.action,A))throw Error('Invalid lesson vectors');
 if(synthetic){if(r.source!=='synthetic-test')throw Error('Simulation accepts only labeled synthetic-test receipts');return;}
 if(r.source!=='mathlib-lean' || !hash(r.claimHash) || !hash(r.receiptHash) || !hash(r.corpusHash) ||
    !hash(r.verifierVersionHash) || typeof r.verified!=='boolean' || r.independentlyReviewed!==true)
   throw Error('Real training requires reviewed Lean attempt receipts and pinned hashes');
}
const encode=x=>[(x[0]+x[1])/2,(x[0]-x[1]+1)/2,(x[2]+x[3])/2,(x[2]-x[3]+1)/2];
const seedRng=seed=>()=>{seed=(1664525*seed+1013904223)>>>0;return seed/4294967296;};
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const hidden=(m,x)=>m.w.map((w,i)=>Math.tanh(dot(w,x)+m.b[i]));
const predict=(m,r)=>{const h=hidden(m,[...encode(r.before),...r.action]);return m.v.map((w,i)=>dot(w,h)+m.c[i]);};
const mse=(records,p)=>records.reduce((sum,r)=>sum+encode(r.after).reduce((s,y,i)=>s+(y-p(r)[i])**2,0)/D,0)/records.length;
function init(seed){const rng=seedRng(seed);const rand=()=>.2*(rng()-.5);return {w:Array.from({length:H},()=>Array.from({length:D+A},rand)),b:Array(H).fill(0),v:Array.from({length:D},()=>Array.from({length:H},rand)),c:Array(D).fill(.5)};}
export function trainPredictor(train,development,{synthetic=false,seed=1234,epochs=40,learningRate=.025}={}){
 if(!Array.isArray(train)||!Array.isArray(development)||train.length<16||development.length<8)throw Error('Insufficient distinct training and development receipts');
 if(!Number.isInteger(epochs)||epochs<1||epochs>100||!Number.isFinite(learningRate)||learningRate<=0||learningRate>.1)throw Error('Training limits exceeded');
 [...train,...development].forEach(r=>validate(r,synthetic));
 if(!synthetic){const keys=new Set(train.map(r=>r.claimHash));if(development.some(r=>keys.has(r.claimHash)))throw Error('Claim overlap in development split');}
 const variance=Array.from({length:D},(_,i)=>{const xs=train.map(r=>encode(r.after)[i]),mean=xs.reduce((a,b)=>a+b,0)/xs.length;return xs.reduce((s,x)=>s+(x-mean)**2,0)/xs.length;});
 if(variance.every(x=>x<1e-6))throw Error('Collapsed target state');
 const m=init(seed),trace=[],rng=seedRng(seed+1);let best=null;
 for(let epoch=1;epoch<=epochs;epoch++){
  for(let n=0;n<train.length;n++){const r=train[Math.floor(rng()*train.length)],x=[...encode(r.before),...r.action],h=hidden(m,x),y=encode(r.after),pred=predict(m,r),dy=pred.map((v,i)=>2*(v-y[i])/D),dh=h.map((v,k)=>dy.reduce((s,d,i)=>s+d*m.v[i][k],0)*(1-v*v));
   for(let i=0;i<D;i++){for(let k=0;k<H;k++)m.v[i][k]-=learningRate*dy[i]*h[k];m.c[i]-=learningRate*dy[i];}
   for(let k=0;k<H;k++){for(let j=0;j<D+A;j++)m.w[k][j]-=learningRate*dh[k]*x[j];m.b[k]-=learningRate*dh[k];}
  }
  const loss=mse(development,r=>predict(m,r));trace.push({epoch,developmentMse:loss});
  if(!best||loss<best.loss)best={loss,model:JSON.parse(JSON.stringify(m)),epoch};
 }
 const baseline=mse(development,r=>encode(r.before)),digest=createHash('sha256').update(JSON.stringify(best.model)).digest('hex');
 return {kind:synthetic?'simulation-only':'unqualified-candidate',dataCounts:{train:train.length,development:development.length},baselineMse:baseline,candidateMse:best.loss,selectedEpoch:best.epoch,targetVariance:variance,trace,model:best.model,modelSha256:digest,eligibleForRelease:false};
}
export function evaluatePredictor(model,holdout,{synthetic=false}={}){
 if(!Array.isArray(holdout)||holdout.length<8)throw Error('Insufficient held-out receipts');
 holdout.forEach(r=>validate(r,synthetic));return {n:holdout.length,persistenceMse:mse(holdout,r=>encode(r.before)),predictorMse:mse(holdout,r=>predict(model,r))};
}
