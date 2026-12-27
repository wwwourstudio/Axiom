import test from 'node:test';
import assert from 'node:assert/strict';
import {BottleneckPrism} from './bottleneck-prism.mjs';
const S=()=>new BottleneckPrism();
const pickRoot=(s,hit=true)=>s.pick({targetId:'prism',x:hit?.5:.01,y:.5});
const split=s=>{const p=pickRoot(s);assert.equal(s.pulse({actionId:'split',token:p.token}).outcome,'split');};
test('initial ready; no real dispatch',()=>{const s=S();const a=s.snapshot();assert.equal(a.phase,'ready');assert.deepEqual(a.workers,[]);assert.deepEqual(a.limits,{simulated:true,realDispatch:false,network:false,renderer:false});assert.equal(s.assign('balance').ok,false);});
test('invalid or out-of-bounds pick',()=>{const s=S();assert.equal(s.pick({targetId:'prism',x:Infinity,y:.4}).reason,'invalid_pick');assert.equal(s.pick({targetId:'none',x:.4,y:.4}).reason,'inactive_target');});
test('miss consumes focus, starts cooldown and does not split',()=>{const s=S();const p=pickRoot(s,false);assert.equal(p.hit,false);assert.equal(s.pulse({actionId:'miss',token:p.token}).outcome,'miss');assert.equal(s.snapshot().phase,'ready');assert.equal(s.pulse({actionId:'reuse',token:p.token}).reason,'stale_or_consumed_focus');});
test('cooldown blocks actions until next logical tick',()=>{const s=S();const p=pickRoot(s,false);s.pulse({actionId:'miss',token:p.token});const q=pickRoot(s);assert.equal(s.pulse({actionId:'early',token:q.token}).reason,'cooldown');s.advance(2);assert.equal(s.pulse({actionId:'tooEarly',token:q.token}).reason,'cooldown');s.advance(1);assert.equal(s.pulse({actionId:'hit',token:q.token}).outcome,'split');});
test('exactly one split despite duplicate and reused action',()=>{const s=S(),p=pickRoot(s);assert.equal(s.pulse({actionId:'x',token:p.token}).outcome,'split');assert.equal(s.pulse({actionId:'x',token:p.token}).reason,'duplicate_action');assert.equal(s.snapshot().events.filter(e=>e.type==='split').length,1);});
test('latest selection invalidates previous selection',()=>{const s=S();const a=pickRoot(s);const b=pickRoot(s);assert.equal(s.pulse({actionId:'old',token:a.token}).reason,'stale_or_consumed_focus');assert.equal(s.pulse({actionId:'new',token:b.token}).outcome,'split');});
test('stale epoch invalidates focus token',()=>{const s=S();const p=pickRoot(s);s.reset();assert.equal(s.pulse({actionId:'stale',token:p.token}).reason,'stale_or_consumed_focus');});
test('three distinct child dependencies and parent blocked',()=>{const s=S();split(s);const x=s.snapshot();assert.equal(x.phase,'split');assert.deepEqual(x.targets.map(t=>t.id),['balance','pattern','count']);assert.ok(x.targets.every(t=>t.status==='pending'));assert.equal(pickRoot(s).reason,'inactive_target');assert.equal(x.events.filter(e=>e.type==='parent_cleared').length,0);});
test('cap and no duplicate assignment',()=>{const s=S();split(s);const a=s.assign('balance');assert.ok(a.ok);assert.equal(s.assign('balance').reason,'leaf_unavailable');const b=s.assign('pattern');assert.ok(b.ok);assert.notEqual(a.workerId,b.workerId);assert.equal(s.assign('count').reason,'worker_cap');assert.equal(s.snapshot().workers.length,2);});
test('wrong child result rejected, returns worker and permits retry',()=>{const s=S();split(s);const a=s.assign('balance');const r=s.complete({workerId:a.workerId,result:14});assert.equal(r.verified,false);assert.equal(s.snapshot().targets[0].status,'pending');assert.equal(s.snapshot().workers.length,0);const b=s.assign('balance');assert.notEqual(a.workerId,b.workerId);assert.equal(s.complete({workerId:a.workerId,result:15}).reason,'stale_or_unknown_worker');assert.equal(s.complete({workerId:b.workerId,result:15}).verified,true);});
test('non-finite and nonnumeric child results fail',()=>{const s=S();split(s);for(const x of ['15',null,NaN,15.5]){let w=s.assign('balance');assert.equal(s.complete({workerId:w.workerId,result:x}).verified,false);}assert.equal(s.snapshot().phase,'split');});
test('cancel releases slot, invalidates receipt and leaves parent blocked',()=>{const s=S();split(s);const a=s.assign('balance');assert.ok(s.cancel(a.workerId).ok);assert.equal(s.complete({workerId:a.workerId,result:15}).reason,'stale_or_unknown_worker');assert.equal(s.snapshot().targets[0].status,'pending');assert.equal(s.snapshot().phase,'split');});
test('parent only clears after all three independent verification results',()=>{const s=S();split(s);const a=s.assign('balance');const b=s.assign('pattern');assert.equal(s.complete({workerId:a.workerId,result:15}).roundCleared,false);const c=s.assign('count');assert.equal(s.complete({workerId:c.workerId,result:3}).roundCleared,false);assert.equal(s.complete({workerId:b.workerId,result:10}).roundCleared,true);const snap=s.snapshot();assert.equal(snap.phase,'cleared');assert.ok(snap.targets.every(t=>t.status==='verified'));assert.equal(snap.workers.length,0);assert.equal(snap.events.filter(e=>e.type==='parent_cleared').length,1);assert.equal(s.assign('count').ok,false);});
test('child user focus cannot bypass independent task checker',()=>{const s=S();split(s);s.advance(3);const a=s.pick({targetId:'balance',x:.2,y:.5});assert.equal(s.pulse({actionId:'leaf',token:a.token}).outcome,'child_focused');assert.equal(s.snapshot().targets[0].status,'pending');});
test('reset cancels pending workers and stale prior epoch results',()=>{const s=S();split(s);const a=s.assign('balance');const epoch=s.snapshot().epoch;const x=s.reset();assert.equal(x.epoch,epoch+1);assert.equal(x.phase,'ready');assert.equal(x.workers.length,0);assert.equal(s.complete({workerId:a.workerId,result:15}).reason,'stale_or_unknown_worker');});
test('external snapshots and task copies cannot mutate internal checker',()=>{const s=S();split(s);let a=s.assign('balance');a.task.values[0]=100;const snap=s.snapshot();snap.targets[0].status='verified';snap.workers.length=0;assert.equal(s.snapshot().targets[0].status,'assigned');assert.equal(s.complete({workerId:a.workerId,result:15}).verified,true);});
test('bounded options and logical time',()=>{assert.throws(()=>new BottleneckPrism({maxWorkers:99}));assert.throws(()=>new BottleneckPrism({cooldownTicks:0}));const s=S();assert.throws(()=>s.advance(-1));assert.throws(()=>s.advance(1000));});
test('one-wide worker cap still resolves every atomic child in sequence',()=>{const s=new BottleneckPrism({maxWorkers:1});split(s);for(const [id,result] of [['balance',15],['pattern',10],['count',3]]){const w=s.assign(id);assert.ok(w.ok);assert.equal(s.snapshot().workers.length,1);assert.ok(s.complete({workerId:w.workerId,result}).verified);}assert.equal(s.snapshot().phase,'cleared');});
test('bounded action log fails closed and reset recovers',()=>{const s=S();for(let i=0;i<256;i++)assert.equal(s.pulse({actionId:'bogus'+i,token:'x'}).reason,'stale_or_consumed_focus');assert.equal(s.pulse({actionId:'overflow',token:'x'}).reason,'round_action_limit');s.reset();const q=pickRoot(s);assert.equal(s.pulse({actionId:'new',token:q.token}).outcome,'split');});

test('malformed event objects do not crash or mutate phase',()=>{const s=S();for(const x of [null,1,'abc',[]]){assert.equal(s.pick(x).reason,'invalid_pick');assert.equal(s.pulse(x).reason,'invalid_action');assert.equal(s.complete(x).reason,'invalid_result');}assert.equal(s.snapshot().phase,'ready');});
test('target assigned after pick prevents stale hit even when cooldown expires',()=>{const s=S();split(s);s.advance(3);const p=s.pick({targetId:'balance',x:.2,y:.5});assert.ok(p.ok);s.assign('balance');assert.equal(s.pulse({actionId:'nowInactive',token:p.token}).reason,'inactive_target');assert.equal(s.snapshot().targets[0].status,'assigned');});
test('100 seeded independent simulation sequences: no bypass, duplicates, over-cap or orphan workers',()=>{
 const answers={balance:15,pattern:10,count:3};
 const leaves=Object.keys(answers);
 for(let seed=1;seed<=100;seed++){
  let state=seed,rand=()=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return state/4294967296};
  const s=new BottleneckPrism({maxWorkers:(seed%3)+1});let token='none',lastWorker='none';
  for(let i=0;i<150;i++){
   let snap=s.snapshot();let choice=Math.floor(rand()*9),leaf=leaves[Math.floor(rand()*3)];
   if(choice===0){const p=s.pick({targetId:snap.phase==='ready'?'prism':leaf,x:rand(),y:rand()});if(p.ok)token=p.token;}
   if(choice===1)s.pulse({actionId:'action'+(i%23),token});
   if(choice===2)s.advance(1+Math.floor(rand()*5));
   if(choice===3){const w=s.assign(leaf);if(w.ok)lastWorker=w.workerId;}
   if(choice===4){const w=snap.workers[Math.floor(rand()*snap.workers.length)];s.complete({workerId:w?.workerId||lastWorker,result:w&&rand()>.4?answers[w.targetId]:-1});}
   if(choice===5){const w=snap.workers[Math.floor(rand()*snap.workers.length)];s.cancel(w?.workerId||lastWorker);}
   if(choice===6&&rand()<.1)s.reset();
   if(choice===7&&snap.phase==='ready'){const p=pickRoot(s);s.pulse({actionId:'fixed'+i,token:p.token});}
   if(choice===8)s.pulse({actionId:'bad'+i,token:'stale'});
   snap=s.snapshot();assert.ok(snap.workers.length<=snap.maxWorkers);
   assert.equal(new Set(snap.workers.map(w=>w.targetId)).size,snap.workers.length);
   for(const w of snap.workers)assert.equal(snap.targets.find(l=>l.id===w.targetId).status,'assigned');
   if(snap.phase!=='ready')for(const l of snap.targets)if(l.status==='assigned')assert.equal(snap.workers.filter(w=>w.targetId===l.id).length,1);
   if(snap.phase==='cleared'){assert.ok(snap.targets.every(l=>l.status==='verified'));assert.equal(snap.workers.length,0);}
  }
 }
});
