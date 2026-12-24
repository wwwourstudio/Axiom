export function benchmark(records, seed=1234, epochs=8, width=8){
const rng=()=>{seed=(1664525*seed+1013904223)>>>0;return seed/4294967296};
const tokens=s=>new Set((s.match(/[A-Za-z][A-Za-z0-9_'.]*/g)||[]).flatMap(t=>t.toLowerCase().split(/[_.']/)).filter(t=>t.length>=3&&!["theorem","lemma","forall","type","true","false"].includes(t)));
const overlap=(a,b)=>{let n=0;for(const t of a)if(b.has(t))n++;return n/Math.sqrt(Math.max(1,a.size*b.size))};
let train=[],dev=[],test=[];
for(const f of records){let a=f.rs.map(r=>({...r,st:tokens(r.statement),nm:tokens(r.name)})),freq=new Map(),stop=Math.floor(a.length*.6),middle=Math.floor(a.length*.8);
for(let i=0;i<a.length;i++){let t=a[i],proof=new Set(t.proof.match(/[A-Za-z][A-Za-z0-9_'.]*/g)||[]);let examples=a.slice(0,i).map((c,j)=>({c,j})).filter(({c})=>c.name.length>=5).map(({c,j})=>({name:c.name,y:Number(proof.has(c.name)||[...proof].some(w=>w.endsWith("."+c.name))),x:[overlap(t.st,c.st),overlap(t.st,c.nm),1/Math.sqrt(i-j),Math.log1p(freq.get(c.name)||0)/4]}));if(!examples.some(x=>x.y)||!examples.some(x=>!x.y))continue;(i<stop?train:i<middle?dev:test).push(examples);if(i<stop)for(const e of examples)if(e.y)freq.set(e.name,(freq.get(e.name)||0)+1);}}
if(!train.length||!dev.length||!test.length)throw Error("Insufficient tasks for disjoint splits");
const score=(model,x)=>{const h=model.w.map((w,i)=>Math.tanh(w.reduce((a,v,j)=>a+v*x[j],model.b[i])));return model.v.reduce((a,v,i)=>a+v*h[i],0)};
const evalSet=(set,fn)=>{let hit=[0,0,0],mrr=0;for(const ex of set){const ranked=[...ex].sort((a,b)=>fn(b.x)-fn(a.x));const idx=ranked.findIndex(e=>e.y)+1;[1,5,10].forEach((k,i)=>hit[i]+=Number(idx<=k));mrr+=1/idx}return {n:set.length,top1:hit[0]/set.length,top5:hit[1]/set.length,top10:hit[2]/set.length,mrr:mrr/set.length}};
const baseline=x=>x[0]+x[1]+.1*x[2];const init=()=>({w:Array.from({length:width},()=>Array.from({length:4},()=>.2*(rng()-.5))),b:Array(width).fill(0),v:Array.from({length:width},()=>.2*(rng()-.5))});
const learn=(model,e,sign,scale)=>{let h=model.w.map((w,i)=>Math.tanh(w.reduce((a,v,j)=>a+v*e.x[j],model.b[i])));for(let i=0;i<width;i++){let d=sign*scale*model.v[i]*(1-h[i]*h[i]);for(let j=0;j<4;j++)model.w[i][j]+=d*e.x[j];model.b[i]+=d;model.v[i]+=sign*scale*h[i];}};
let initial=init();let devBaseline=evalSet(dev,baseline);let models=[];
for(const policy of ["random-negative","frontier-negative"]){let model=JSON.parse(JSON.stringify(initial)),start=Date.now(),pairs=0,trace=[];for(let ep=1;ep<=epochs;ep++){for(const ex of train){const pos=ex.filter(e=>e.y),neg=ex.filter(e=>!e.y);for(const p of pos){let sel=[];for(let i=0;i<5;i++)sel.push(neg[Math.floor(rng()*neg.length)]);if(policy==="frontier-negative")sel.sort((a,b)=>score(model,b.x)-score(model,a.x));for(const n of sel.slice(0,3)){const margin=score(model,p.x)-score(model,n.x);const lr=.035/(1+Math.exp(Math.max(-40,Math.min(40,margin))));learn(model,p,1,lr);learn(model,n,-1,lr);pairs++}}}trace.push({epoch:ep,...evalSet(dev,x=>score(model,x))});}models.push({policy,model,dev:trace.at(-1),trace,pairs,elapsedMs:Date.now()-start})}
models.sort((a,b)=>b.dev.mrr-a.dev.mrr);const chosen=models[0];const promoted=chosen.dev.mrr>devBaseline.mrr&&chosen.dev.top1>=devBaseline.top1&&chosen.dev.top5>=devBaseline.top5;const finalScore=promoted?x=>score(chosen.model,x):baseline;
return {scope:"Exploratory source-derived premise retrieval; same-file chronological split, not Lean-verified labels, not JEPA or proof success. Fresh random neural weights.",trainingTasks:train.length,developmentTasks:dev.length,testTasks:test.length,devBaseline,results:models,selected:promoted?chosen.policy:"retain lexical baseline",heldoutBaseline:evalSet(test,baseline),heldoutSelected:evalSet(test,finalScore),promotion:"development-only candidate selection; no release or production promotion; use untouched theorem-family holdout and kernel verification first"};
}
export function extract(content){
  const clean=content.replace(/\/-[\s\S]*?-\//g," ").replace(/--[^\n]*/g," ");
  const ms=[...clean.matchAll(/^(?:@[^\n]*\n)*(?:private\s+|protected\s+)?(?:theorem|lemma)\s+([\w'.₀-₉]+)\b([\s\S]*?)(?=^(?:@[^\n]*\n)*(?:(?:private\s+|protected\s+)?(?:theorem|lemma|def|abbrev|instance|structure|class|example)\b|namespace\b|end\b|section\b)|$(?![\s\S]))/gm)];
  return ms.flatMap(m=>{let i=m[2].indexOf(":=");if(i<0)return [];let statement=m[2].slice(0,i),proof=m[2].slice(i+2);return /\b(sorry|admit)\b/.test(proof)?[]:[{name:m[1],statement,proof}]});
}

