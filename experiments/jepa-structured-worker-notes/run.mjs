import{trainPredictor,evaluatePredictor}from'../../src/teacher.mjs';import{createHash}from'node:crypto';import{readFileSync}from'node:fs';import assert from'node:assert/strict';
const names=['retain','request','omit'],sha=x=>createHash('sha256').update(x).digest('hex'),digest=x=>sha(JSON.stringify(x)),enc=x=>[(x[0]+x[1])/2,(x[0]-x[1]+1)/2,(x[2]+x[3])/2,(x[2]-x[3]+1)/2],cls=i=>Array.from({length:4},(_,j)=>+(i===j)),dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
function predict(m,r){const x=[...enc(r.before),...r.action],h=m.w.map((w,i)=>Math.tanh(dot(w,x)+m.b[i]));return m.v.map((w,i)=>dot(w,h)+m.c[i]);}
function choose(m,r){const y=predict(m,r);return names.map((_,i)=>[i,enc(cls(i)).reduce((s,x,j)=>s+(x-y[j])**2,0)]).sort((a,b)=>a[1]-b[1])[0][0];}
const version='synthetic-note-checker-v1';
function note({scope,prereq,worker,op,a,b,valid=true}){const value=(op==='add'?a+b:a*b)+(valid?0:1),witness={op,a,b,value};const evidenceId=digest([scope,prereq,witness,version]);return{scope,prereq,worker,witness,evidenceId,version,noteId:digest([worker,evidenceId])};}
function verified(n){if(!n.witness||!['add','mul'].includes(n.witness.op)||n.version!==version)return false;const{op,a,b,value}=n.witness;return [a,b,value].every(Number.isSafeInteger)&&value===(op==='add'?a+b:a*b)&&n.evidenceId===digest([n.scope,n.prereq,n.witness,n.version]);}
function inspect(f){const n=f.note,relevant=+(n.scope===f.scope&&f.required.includes(n.prereq)),valid=+verified(n);
 const duplicate=+(valid&&f.previous.some(p=>p.scope===f.scope&&p.prereq===n.prereq&&verified(p)&&p.evidenceId===n.evidenceId));
 const conflict=+Boolean(n.witness&&f.companions.some(p=>p.scope===f.scope&&p.prereq===n.prereq&&p.witness&&p.witness.value!==n.witness.value));
 const expected=!relevant?2:!valid?1:duplicate?2:0;
 return{before:[relevant,valid,duplicate,conflict],expected};
}
function fixture(split,i,offset=0,pattern=null){const j=offset+i,scope='note-owner-'+j%5,op=split==='train'?'add':'mul',pr='lemma-'+split+'-'+j,a=j+2,b=j%13+1;
 const mask=pattern===null?([3,1,7,2,11,9,6,0,15,8,10,14][i%12]):pattern;
 const relevant=!!(mask&1),valid=!!(mask&2),dup=!!(mask&4),conflict=!!(mask&8);
 assert.ok(!dup||valid);
 const n=note({scope,prereq:pr,worker:'worker-'+i,op,a,b,valid});
 const previous=dup?[note({scope,prereq:pr,worker:'worker-prior',op,a,b,valid:true})]:[];
 const companions=conflict?[note({scope,prereq:pr,worker:'worker-contradict',op,a,b,valid:!valid})]:[];
 const f={id:split+'-'+j,scope,required:relevant?[pr]:['other-'+pr],note:n,previous,companions};
 const r=inspect(f);assert.deepEqual(r.before,[+relevant,+valid,+dup,+conflict]);return f;}
function row(f){const r=inspect(f);return{...r,fixture:f,source:'synthetic-test',action:[0,0,0],after:cls(r.expected)};}
function cases(split,n,offset=0,contrast=false){const masks=Array.from({length:16},(_,i)=>i).filter(i=>!(i&4)||(i&2));return Array.from({length:n},(_,i)=>row(fixture(split,i,offset,contrast?masks[i%masks.length]:null)));}
function score(m,rs){const cm=names.map(()=>names.map(()=>0));for(const r of rs)cm[r.expected][choose(m,r)]++;return{n:rs.length,correct:cm.reduce((s,x,i)=>s+x[i],0),confusion:cm,baseline:rs.filter(r=>inspect(r.fixture).expected===r.expected).length,patterns:new Set(rs.map(r=>JSON.stringify(r.before))).size,loss:evaluatePredictor(m,rs,{synthetic:true})};}
const src=readFileSync(new URL('../../src/teacher.mjs',import.meta.url));assert.equal(createHash('sha1').update('blob '+src.length+'\0').update(src).digest('hex'),'39e35f637896057ed6af8025d55e915fec3dd50f');
function fit(t,d){return trainPredictor(t,d,{synthetic:true,seed:1234,epochs:100,learningRate:.025});}
const t=cases('train',100),d=cases('dev',48,1000),h=cases('hold',100,2000),c=cases('contrast',72,3000,true);
let fitted=fit(t,d);const s1=score(fitted.model,h),c1=score(fitted.model,c);console.log(JSON.stringify({stage100:s1,contrast:c1,model:fitted.modelSha256,teacherHash:sha(src)},null,2));
if(s1.correct!==h.length||c1.correct!==c.length){const t2=cases('branch',100,4000,true),d2=cases('dev2',48,5000,true),h2=cases('fresh2',120,6000,true);fitted=fit([...t,...t2],d2);console.log(JSON.stringify({stage200:score(fitted.model,h2),retention:score(fitted.model,h),contrastRetest:score(fitted.model,c),model:fitted.modelSha256,method:'same initialization refit, no resume API'},null,2));}
const fresh=cases('aggregate-hold',120,7000,true);
const output=[],stats={n:fresh.length,modelCorrect:0,retained:0,requested:0,omitted:0,rejectedModelMismatch:0,hardInvalidRetention:0};
function select(f){const r=inspect(f),input={before:r.before,action:[0,0,0]},actual=choose(fitted.model,input),n=f.note;
 if(actual!==r.expected){stats.rejectedModelMismatch++;return{accepted:false,rawAction:names[actual],noteId:n.noteId,checker:'model-disagreed'};}
 stats.modelCorrect++;if(actual===0){assert.ok(verified(n)&&r.before[0]&&!r.before[2]);stats.retained++;}else if(actual===1)stats.requested++;else stats.omitted++;
 const rec={source:'actual-pinned-teacher-numeric-selection',model:fitted.modelSha256,scopeHash:sha(f.scope),selectedAction:names[actual],latentPrediction:predict(fitted.model,input),sourceNoteId:n.noteId,evidenceId:actual===0?n.evidenceId:null,missingPrerequisiteId:actual===1?n.prereq:null,checker:'independent-typed-fixture',verifiedFact:actual===0,execution:'none'};
 const receiptId=digest(rec);return{accepted:true,...rec,receiptId};
}
for(const r of fresh){const selected=select(r.fixture);output.push(selected);}
console.log(JSON.stringify({aggregate:{...stats,model:fitted.modelSha256,receiptDigest:digest(output),records:output.slice(0,3)},qualification:'typed selections and caller-supplied evidence/prerequisite IDs; no generated prose or new facts'},null,2));
// Combined worker note pool: verified fact, independently verified equivalent duplicate,
// conflicting unverified worker note, irrelevant note, and untrusted reported failure.
const aggregateSnapshot={...stats};
const scope='synthetic-math-scope',pr='fixture:lemma-1',base={scope,prereq:pr,op:'mul',a:3,b:7};
const a=note({...base,worker:'worker-a'}),b=note({...base,worker:'worker-b'}),bad=note({...base,worker:'worker-c',valid:false}),other=note({...base,prereq:'outside-goal',worker:'worker-d'});
const failure={scope,prereq:'synthetic:typed-obligation-reported',worker:'untrusted-report',witness:null,version,noteId:sha('synthetic:untrusted-type-failure'),evidenceId:null};
const pool=[a,b,bad,other,failure],combined=[],retained=[];
for(const n of pool){const f={scope,required:[pr,failure.prereq],note:n,previous:[...retained],companions:pool.filter(x=>x!==n)};const r=select(f);combined.push(r);if(r.accepted&&r.selectedAction==='retain')retained.push(n);}
const kept=combined.filter(r=>r.selectedAction==='retain'),requests=combined.filter(r=>r.selectedAction==='request'),omits=combined.filter(r=>r.selectedAction==='omit');
console.log(JSON.stringify({combinedPool:{notesRead:pool.length,retained:kept.length,requests:requests.length,omitted:omits.length,records:combined,receiptDigest:digest(combined),failureQualification:'synthetic failure report untrusted, prerequisite label supplied to adapter, no proof generated'},allSelectedRecordsDigest:digest(output)},null,2));

assert.equal(fitted.modelSha256,'ceb9b50b5e59f14df5a2c7c6c96741db2e0eb4f3c65b4a7fef83a234d5e0be69');
assert.equal(s1.correct,100);assert.equal(c1.correct,72);
assert.equal(aggregateSnapshot.modelCorrect,120);assert.equal(aggregateSnapshot.retained,20);assert.equal(aggregateSnapshot.requested,20);assert.equal(aggregateSnapshot.omitted,80);assert.equal(aggregateSnapshot.rejectedModelMismatch,0);
assert.deepEqual([kept.length,requests.length,omits.length],[1,2,2]);assert.equal(sha(JSON.stringify(fitted.model)),fitted.modelSha256);
const manifest={schema:'synthetic-note-experiment-v1',train:t.length,development:d.length,holdout:h.length,contrast:c.length,aggregation:fresh.length,trainFixtureIds:t.map(r=>r.fixture.id),developmentFixtureIds:d.map(r=>r.fixture.id),holdoutFixtureIds:h.map(r=>r.fixture.id),contrastFixtureIds:c.map(r=>r.fixture.id),aggregationFixtureIds:fresh.map(r=>r.fixture.id)};
assert.equal(new Set([...t,...d,...h,...c,...fresh].map(r=>r.fixture.id)).size,t.length+d.length+h.length+c.length+fresh.length);
console.log(JSON.stringify({qualificationManifest:manifest,checkpoint:{model:fitted.model,modelSha256:fitted.modelSha256,source:'synthetic-test',eligibleForRelease:false},scored:{holdout:s1,contrast:c1,aggregate:aggregateSnapshot,combined:{retained:kept.length,requested:requests.length,omitted:omits.length},recordDigest:digest(output),combinedDigest:digest(combined)},records:combined},null,2));
