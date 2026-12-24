// Uncle Ted. Small nine-plus-one curriculum experiment on observed camera transitions.
// No simulator labels used for next-location targets. Teacher score is learned on training-only validation.
export function runCurriculum(data,{rounds=24,perSlot=12,replications=24}={}){
 const kinds=['cloth','ballDrop','pendulum','spring','collision','particles','wind','balloon','fluid','counterweight'];
 const rng=s=>{let n=s>>>0;return()=>((n=(Math.imul(n,1664525)+1013904223)>>>0)/4294967296)};
 function rows(replays){return replays.flatMap(r=>r.sequences.flatMap(s=>s.frames.slice(2).flatMap((f,i)=>{let a=s.frames[i].observed,b=s.frames[i+1].observed,c=f.observed;return a&&b&&c?[{world:s.worldId,kind:kinds.indexOf(s.kind),x:[1,b[0]-a[0],b[1]-a[1],b[0],b[1],b[2]],y:[c[0]-b[0],c[1]-b[1]]}]:[]})))}
 if(data.train.length<6||!data.test.length)throw Error('need world-level splits');
 const fit=rows(data.train.slice(0,4)),val=rows(data.train.slice(4)),test=rows(data.test);
 const ids=new Set(fit.map(x=>x.world)),valIds=new Set(val.map(v=>v.world));if(val.some(x=>ids.has(x.world))||test.some(x=>ids.has(x.world))||test.some(x=>valIds.has(x.world)))throw Error('world leakage');
 const buckets=kinds.map((_,k)=>fit.filter(x=>x.kind===k));if(buckets.some(b=>!b.length))throw Error('missing lesson');
 const pick=(k,r)=>Array.from({length:perSlot},()=>buckets[k][Math.floor(r()*buckets[k].length)]);
 function update(w,batch){for(const x of batch)for(let k=0;k<2;k++){let y=0;for(let j=0;j<6;j++)y+=w[k*6+j]*x.x[j];let e=y-x.y[k];for(let j=0;j<6;j++)w[k*6+j]-=.012*e*x.x[j]}return w}
 function loss(w,rows){let s=0;for(const x of rows)for(let k=0;k<2;k++){let v=0;for(let j=0;j<6;j++)v+=w[k*6+j]*x.x[j];s+=(v-x.y[k])**2}return s/(2*rows.length)}
 function velocity(rows){let s=0;for(const x of rows){s+=(x.x[1]-x.y[0])**2+(x.x[2]-x.y[1])**2}return Math.sqrt(s/(2*rows.length))}
 // Learn expected validation-loss improvement by lesson. Actual student update, not fabricated reward.
 const gain=Array(10).fill(0),count=Array(10).fill(0),teacherR=rng(7819),w=new Float64Array(12);
 const start=Date.now();
 for(let r=0;r<rounds;r++){for(let k=0;k<9;k++)update(w,pick(k,teacherR));let before=loss(w,val);for(let k=0;k<10;k++){let trial=Float64Array.from(w);update(trial,pick(k,teacherR));let delta=before-loss(trial,val);gain[k]+=delta;count[k]++}update(w,pick(r%10,teacherR));}
 const learned=gain.map((v,k)=>v/count[k]);const selected=learned.indexOf(Math.max(...learned));
 const results={fixed:[],random:[],learned:[]};
 for(let n=0;n<replications;n++){const r=rng(100000+n*31),fixed=[],trial=[];for(let j=0;j<rounds;j++){const base=Array.from({length:9},(_,k)=>pick(k,r));const all=Array.from({length:10},(_,k)=>pick(k,r));fixed.push({base,all});trial.push(Math.floor(r()*10))}
  for(const policy of Object.keys(results)){const w=new Float64Array(12),choices=[];for(let j=0;j<rounds;j++){for(const b of fixed[j].base)update(w,b);const k=policy==='fixed'?9:policy==='random'?trial[j]:selected;choices.push(k);update(w,fixed[j].all[k]);}results[policy].push({rmse:Math.sqrt(loss(w,test)),valRMSE:Math.sqrt(loss(w,val)),weights:Array.from(w),choices})}
 }
 const agg=rs=>({mean:rs.reduce((s,r)=>s+r.rmse,0)/rs.length,min:Math.min(...rs.map(r=>r.rmse)),max:Math.max(...rs.map(r=>r.rmse)),validationMean:rs.reduce((s,r)=>s+r.valRMSE,0)/rs.length});
 const summary=Object.fromEntries(Object.entries(results).map(([k,v])=>[k,agg(v)]));return {fitRows:fit.length,validationRows:val.length,developmentTestRows:test.length,studentParameters:12,teacherParameters:10,teacherInterventions:rounds*10,teacherExtraStudentUpdates:rounds*10*perSlot,studentUpdatesPerPolicy:rounds*10*perSlot,replications,teacherLearnedGains:Object.fromEntries(kinds.map((k,i)=>[k,learned[i]])),chosen:kinds[selected],summary,baselinePersistence:Math.sqrt(loss(new Float64Array(12),test)),baselineVelocity:velocity(test),teacherWinsVsFixed:results.learned.filter((r,i)=>r.rmse<results.fixed[i].rmse).length,teacherWinsVsRandom:results.learned.filter((r,i)=>r.rmse<results.random[i].rmse).length,teacherCheckpoint:learned,elapsedMs:Date.now()-start,developmentOnly:true};
}