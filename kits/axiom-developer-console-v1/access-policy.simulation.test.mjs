import test from 'node:test';
import assert from 'node:assert/strict';
import {ACTIONS,IDENTITIES,simulateAccess} from './access-policy.simulation.mjs';
const BASE={identity:'verified-owner',sameOwner:true,sameSite:true,sessionCurrent:true,registryCurrent:true,strongDevice:true,recentReauth:true,matrixUidMatch:false,matrixClaim:false,recoveryReviewed:false,keyActive:true,keyNotExpired:true,keyVersionCurrent:true,keyScopeMatch:true,licenseCurrent:true,offline:false,offlineLeaseCurrent:true,localCacheVerified:true};
const el=(action,f={})=>simulateAccess(action,{...BASE,...f}).decision==='eligible';
test('denied-by-default malformed and unknown action controls',()=>{
 for(const f of [null,{}, {...BASE,extra:true},{...BASE,sameOwner:'true'},{...BASE,identity:'admin'}])assert.equal(simulateAccess('metadata-read',f).decision,'deny');
 assert.equal(simulateAccess('not-declared',BASE).decision,'deny');
});
test('ordinary account accessible read, sensitive action step-up and expired protective revoke',()=>{
 assert(el('metadata-read',{strongDevice:false,recentReauth:false}));
 assert(el('license-review',{strongDevice:false,recentReauth:false,licenseCurrent:false}));
 for(const a of ['site-register','key-issue','key-revoke','device-pair','device-revoke','license-change']){
   assert(el(a));assert(!el(a,{strongDevice:false}));assert(!el(a,{recentReauth:false}));assert(!el(a,{sameOwner:false}));assert(!el(a,{sameSite:false}));
 }
 assert(el('key-revoke',{licenseCurrent:false}));assert(el('device-revoke',{licenseCurrent:false}));assert(!el('key-issue',{licenseCurrent:false}));
});
test('Matrix administration scoped and never implied by site owner or key',()=>{
 assert(el('matrix-admin',{identity:'verified-matrix',matrixUidMatch:true,matrixClaim:true}));
 for(const k of ['matrixUidMatch','matrixClaim','strongDevice','recentReauth','sessionCurrent','sameOwner','registryCurrent'])assert(!el('matrix-admin',{identity:'verified-matrix',matrixUidMatch:true,matrixClaim:true,[k]:false}));
 assert(!el('matrix-admin',{identity:'verified-owner',matrixUidMatch:true,matrixClaim:true}));
 assert(!el('metadata-read',{identity:'verified-matrix',matrixUidMatch:true,matrixClaim:true}));
 assert(!el('matrix-admin',{identity:'site-key',matrixUidMatch:true,matrixClaim:true}));
});
test('key lifecycle, scope and unrelated action boundaries',()=>{
 for(const a of ['site-key-status','site-key-help','site-key-receipt']){
  assert(el(a,{identity:'site-key'}));
  for(const k of ['sameOwner','sameSite','registryCurrent','keyActive','keyNotExpired','keyVersionCurrent','keyScopeMatch','licenseCurrent'])assert(!el(a,{identity:'site-key',[k]:false}));
 }
 for(const a of ACTIONS.filter(a=>!a.startsWith('site-key-')))assert(!el(a,{identity:'site-key'}));
});
test('offline grace limited to verified owner local read, recovery never issues keys',()=>{
 assert(el('offline-local-read',{offline:true,registryCurrent:false}));
 for(const k of ['sameOwner','sameSite','sessionCurrent','offlineLeaseCurrent','localCacheVerified','licenseCurrent'])assert(!el('offline-local-read',{offline:true,[k]:false}));
 for(const a of ACTIONS.filter(a=>a!=='offline-local-read'))assert(!el(a,{offline:true}));
 assert(!el('recovery-review'));
 assert.equal(simulateAccess('recovery-review',{...BASE,recoveryReviewed:true,strongDevice:false,recentReauth:false}).reason,'review-only-no-access-grant');
 assert(!el('key-issue',{recoveryReviewed:true,strongDevice:false}));
});
test('independent exhaustive 14 actions × 6 identity classes × 2^17 fixture combinations',()=>{
 // Independent expected rule sets from the documented policy. Every false
 // action must remain nonexecuting and all outcomes are labeled simulation.
 const bools=Object.keys(BASE).filter(k=>k!=='identity');
 let evaluated=0,eligible=0,denied=0;
 const prereq=(f,names)=>names.every(k=>f[k]);
 const ordinary=['metadata-read','license-review'];
 const protective=['key-revoke','device-revoke','license-change'];
 const lease=['sameOwner','sameSite','sessionCurrent','offlineLeaseCurrent','localCacheVerified','licenseCurrent'];
 const key=['sameOwner','sameSite','registryCurrent','keyActive','keyNotExpired','keyVersionCurrent','keyScopeMatch','licenseCurrent'];
 const matrix=['sameOwner','sessionCurrent','registryCurrent','matrixUidMatch','matrixClaim','strongDevice','recentReauth'];
 const owner=['sameOwner','sameSite','sessionCurrent','registryCurrent'];
 for(let n=0;n<(1<<bools.length);n++){
  const b=Object.fromEntries(bools.map((name,i)=>[name,Boolean(n&(1<<i))]));
  for(const identity of IDENTITIES){
   const f={identity,...b};
   for(const action of ACTIONS){
    let expected=false;
    if(b.offline){expected=identity==='verified-owner'&&action==='offline-local-read'&&prereq(f,lease)}
    else if(action.startsWith('site-key-')){expected=identity==='site-key'&&prereq(f,key)}
    else if(action==='matrix-admin'){expected=identity==='verified-matrix'&&prereq(f,matrix)}
    else if(identity==='verified-owner'&&prereq(f,owner)){
      if(ordinary.includes(action))expected=true;
      else if(action==='recovery-review')expected=f.recoveryReviewed;
      else if(protective.includes(action))expected=prereq(f,['strongDevice','recentReauth']);
      else if(['site-register','key-issue','device-pair'].includes(action))expected=prereq(f,['strongDevice','recentReauth','licenseCurrent']);
    }
    const got=simulateAccess(action,f);evaluated++;
    if(got.decision==='eligible')eligible++;else denied++;
    if((got.decision==='eligible')!==expected||!got.simulation||got.execution!=='none')assert.fail(JSON.stringify({action,f,got,expected}));
   }
  }
 }
 console.log(JSON.stringify({evaluated,eligible,denied,unexpected:0}));
 assert.equal(evaluated,14*6*(1<<17));assert.equal(evaluated,eligible+denied);
});
