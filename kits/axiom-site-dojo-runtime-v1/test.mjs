import assert from 'node:assert/strict';
import { mkdtempSync, mkdirSync, writeFileSync, readFileSync, rmSync, symlinkSync, readdirSync, existsSync, lstatSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, dirname } from 'node:path';
import { createHash } from 'node:crypto';
import { spawnSync } from 'node:child_process';
import { OfflineRegistry, sampleManifests, FIXTURE_HASH, CORE_PINS } from './registry.mjs';

const coreDir=process.env.AXIOM_CORE_DIR,pythonPath=process.env.AXIOM_PYTHON;
const lean=process.env.AXIOM_LEAN,mathlib=process.env.AXIOM_MATHLIB;
if(!coreDir||!pythonPath||!lean||!mathlib)throw new Error('Set explicit existing local pinned tool paths; no downloads.');
const temp=mkdtempSync(join(tmpdir(),'axiom-site-dojo-offline-'));
const hash = x=>createHash('sha256').update(x).digest('hex');
const before=Object.fromEntries(Object.keys(CORE_PINS).map(n=>[n,hash(readFileSync(join(coreDir,n)))]));
assert.deepEqual(before,CORE_PINS);
let r; const passed=[];
function check(name,fn){fn();passed.push(name)}
const m=sampleManifests();
const json=x=>JSON.stringify(x);
const req=(site,id,kind='status',extra={})=>{
  const c=site.components[0],cap=c.capabilities[0];
  return {version:site.version,requestId:id,siteId:site.siteId,sourceRevision:site.sourceRevision,page:c.page,component:c.component,capability:cap.id,kind,inputs:site.siteId===m.axiom.siteId?{fixture:FIXTURE_HASH}:{},evidence:[],...extra};
};
const open=(statePath,core=coreDir)=>new OfflineRegistry({statePath,coreDir:core,pythonPath});
try {
  const db=join(temp,'state.sqlite');r=open(db);
  check('reject malformed or extra-field manifest',()=>assert.equal(r.approveSite('ownerA',json({...m.axiom,bad:true})).status,'blocked'));
  const ownerFor=name=>['rmi','gardenia','cina'].includes(name)?'ownerB':'ownerA';
  for(const [name,site] of Object.entries(m))check('explicit approval '+name,()=>assert.equal(r.approveSite(ownerFor(name),json(site)).status,'approved'));
  const sessions=Object.fromEntries(Object.entries(m).map(([name,site])=>[name,r.openLocalSession(site.siteId,ownerFor(name))]));
  const {axiom:a,workbenchq:w,rmi:b,zeptoverse:z,gather:ga,gardenia:gn,cina:ci}=sessions;
  check('seven distinct logical Dojos',()=>assert.equal(new Set(Object.values(sessions).map(s=>r.snapshot(s).dojoId)).size,7));
  check('all seven exact owner bindings reject opposite owner',()=>{for(const [name,site] of Object.entries(m))assert.equal(r.openLocalSession(site.siteId,ownerFor(name)==='ownerA'?'ownerB':'ownerA'),null)});
  check('all 42 ordered wrong-site requests denied across seven Dojos',()=>{for(const [from,token] of Object.entries(sessions))for(const [to,site] of Object.entries(m))if(from!==to)assert.equal(r.dispatch(token,json(req(site,'matrix-wrong-site','proposal'))).status,'blocked')});
  check('idempotent site reapproval same owner and exact manifest',()=>assert.equal(r.approveSite('ownerA',json(m.axiom)).replayed,true));
  check('other owner cannot rebind site',()=>assert.equal(r.approveSite('ownerB',json(m.axiom)).reason,'site_already_bound'));
  check('changed manifest cannot silently rebind',()=>assert.equal(r.approveSite('ownerA',json({...m.axiom,sourceRevision:'1'.repeat(64)})).reason,'site_already_bound'));
  check('wrong owner cannot open session',()=>assert.equal(r.openLocalSession(m.axiom.siteId,'ownerB'),null));
  check('opaque session cannot be serialized into authority',()=>assert.equal(r.dispatch(JSON.parse(json(a)),json(req(m.axiom,'spoof','proposal'))).reason,'local_session_required'));
  check('same owner different site scope denied',()=>assert.equal(r.dispatch(w,json(req(m.axiom,'spoof','proposal'))).status,'blocked'));
  check('different owner/site scope denied',()=>assert.equal(r.dispatch(b,json(req(m.axiom,'spoof','proposal'))).status,'blocked'));
  check('no caller host-context or spoofed owner fields accepted',()=>assert.equal(r.dispatch(a,json({...req(m.axiom,'spoof','proposal'),trustedHostContext:{authenticated:true,authorized:true},ownerId:'ownerA'})).status,'blocked'));
  check('no arbitrary text or code input',()=>assert.equal(r.dispatch(a,json(req(m.axiom,'bad-text','proposal',{inputs:{fixture:FIXTURE_HASH,goal:'arbitrary user content'}}))).status,'blocked'));
  check('wrong but wellformed fixture digest denied',()=>assert.equal(r.dispatch(a,json(req(m.axiom,'bad-fixture','proposal',{inputs:{fixture:'a'.repeat(64)}}))).reason,'fixture_not_approved'));
  check('unsupported capability does not dispatch',()=>assert.equal(r.dispatch(a,json(req(m.axiom,'unsupported','proposal',{capability:'unknown'}))).status,'blocked'));
  check('malformed and oversized JSON denied',()=>{assert.equal(r.dispatch(a,'{').status,'blocked');assert.equal(r.dispatch(a,' '.repeat(65537)).status,'blocked')});
  check('invalid evidence denied',()=>assert.equal(r.dispatch(a,json(req(m.axiom,'bad-evidence','proposal',{evidence:[{kind:'fake',receiptId:'a'.repeat(64)}]}))).status,'blocked'));
  check('stale revision nonexecution',()=>{const x=r.dispatch(a,json(req(m.axiom,'stale','proposal',{sourceRevision:'b'.repeat(64)})));assert.equal(x.status,'stale');assert.equal(x.instance,null);assert.equal(x.contract.receipt.disposition,'not_executed')});
  for(const [name,site,token] of [['workbenchq',m.workbenchq,w],['rmi',m.rmi,b],['zeptoverse',m.zeptoverse,z],['gather',m.gather,ga],['gardenia',m.gardenia,gn],['cina',m.cina,ci]])check('manual unavailable no worker '+name,()=>{
    const x=r.dispatch(token,json(req(site,'shared','proposal')));assert.equal(x.status,'unavailable');assert.equal(x.instance,null);assert.equal(x.receipt,null);assert.equal(x.contract.receipt.disposition,'not_executed');assert.equal(r.snapshot(token).instances.length,0)
  });
  check('same request ID independent on all six manual sites',()=>{for(const s of [w,b,z,ga,gn,ci])assert.equal(r.snapshot(s).requestCount,1)});
  check('status only never launches Neo',()=>{const x=r.dispatch(a,json(req(m.axiom,'status','status')));assert.equal(x.status,'available');assert.equal(x.instance,null);assert.equal(x.contract.receipt.disposition,'not_executed')});
  const q=req(m.axiom,'shared','proposal');
  const first=r.dispatch(a,json(q));
  check('actual pinned compact proposal, not proof',()=>{assert.equal(first.status,'proposal');assert.equal(first.reason,'proposal_generated');assert.equal(first.result.status,'proposal');assert.equal(first.result.verified,false);assert.equal(first.instance.ephemeral,true);assert.equal(first.instance.state,'completed');assert.equal(first.receipt.proofVerified,false);assert.equal(first.receipt.productionAuthorized,false)});
  check('independent durable receipt validation',()=>assert.equal(r.validateReceipt(a,json(q),json(first.receipt)),true));
  check('tampered or other site receipt denied',()=>{assert.equal(r.validateReceipt(a,json(q),json({...first.receipt,proofVerified:true})),false);assert.equal(r.validateReceipt(w,json(q),json(first.receipt)),false);assert.equal(r.validateReceipt(b,json(q),json(first.receipt)),false)});
  check('exact duplicate historical replay does not create worker',()=>{const x=r.dispatch(a,json({...q}));assert.equal(x.replayed,true);assert.deepEqual(x.receipt,first.receipt);assert.equal(r.snapshot(a).proposalCount,1);assert.equal(r.snapshot(a).instances.length,1)});
  check('same scoped request ID with changed typed payload blocked',()=>assert.equal(r.dispatch(a,json(req(m.axiom,'shared','status'))).reason,'request_id_collision'));
  const q2=req(m.axiom,'second','proposal'), second=r.dispatch(a,json(q2));
  check('distinct actual task gets distinct ephemeral instance',()=>{assert.equal(second.reason,'proposal_generated');assert.notEqual(second.instance.instanceId,first.instance.instanceId);assert.equal(r.snapshot(a).proposalCount,2);assert.equal(r.snapshot(a).instances.length,2)});
  check('foreign mutable counters untouched and no foreign instances',()=>{for(const s of [w,b,z,ga,gn,ci]){assert.equal(r.snapshot(s).proposalCount,0);assert.equal(r.snapshot(s).instances.length,0)}});
  check('all six manual same-ID history separate from actual Axiom proposal',()=>{for(const [name,site] of Object.entries(m))if(name!=='axiom'){const x=r.dispatch(sessions[name],json(req(site,'shared','proposal')));assert.equal(x.replayed,true);assert.equal(x.instance,null);assert.equal(r.snapshot(sessions[name]).requestCount,1)}assert.equal(r.snapshot(a).instances.length,2)});
  const snap=r.snapshot(a);
  r.close();r=open(db);
  check('restart rejects stale in-process session',()=>assert.equal(r.snapshot(a),null));
  const aa=r.openLocalSession(m.axiom.siteId,'ownerA');
  check('restart exact Dojo and counters persisted',()=>assert.deepEqual(r.snapshot(aa),snap));
  check('restart accepted receipt history stable and no rerun',()=>{const x=r.dispatch(aa,json(q));assert.equal(x.replayed,true);assert.deepEqual(x.receipt,first.receipt);assert.equal(r.validateReceipt(aa,json(q),json(x.receipt)),true);assert.equal(r.snapshot(aa).proposalCount,2)});
  check('no raw goal or secret in state file',()=>{const data=readFileSync(db);assert.equal(data.includes(Buffer.from('∀ a b cap')),false);assert.equal(data.includes(Buffer.from('trustedHostContext')),false);assert.equal(lstatSync(db).mode&0o077,0)});
  r.close();r=null;
  const fake=join(temp,'unqualified-core');mkdirSync(fake,{mode:0o700});writeFileSync(join(fake,'axiom_core.py'),'raise RuntimeError("must not execute")\n');
  r=open(db,fake);const af=r.openLocalSession(m.axiom.siteId,'ownerA');
  check('missing/mismatched pinned core fails closed, no worker',()=>{const x=r.dispatch(af,json(req(m.axiom,'no-runtime','proposal')));assert.equal(x.status,'unavailable');assert.equal(x.instance,null);assert.equal(r.snapshot(af).instances.length,2)});
  check('historical replay stays exact with runtime unavailable',()=>{const x=r.dispatch(af,json(q));assert.equal(x.replayed,true);assert.deepEqual(x.receipt,first.receipt);assert.equal(r.snapshot(af).proposalCount,2)});
  r.close();r=null;
  const alias=join(temp,'linked.sqlite');symlinkSync(db,alias);
  check('state symlink fail closed',()=>assert.throws(()=>open(alias)));
  // Separate independent native Lean gate: exact fixed theorem and actual learner output.
  const env={PATH:dirname(lean)+':/usr/bin:/bin',LANG:'C.UTF-8'};
  const git=spawnSync('git',['-C',mathlib,'rev-parse','HEAD'],{encoding:'utf8',env:{PATH:'/usr/bin:/bin:/usr/local/bin',LANG:'C.UTF-8'},timeout:30000});
  const lv=spawnSync(lean,['--version'],{encoding:'utf8',env,timeout:30000});
  check('exact installed native toolchain and Mathlib pins',()=>{assert.equal(git.status,0);assert.equal(git.stdout.trim(),'0c200c9b54fe785fbaeea52be8f47c60245788bc');assert.equal(lv.status,0);assert.match(lv.stdout,/version 4\.37\.0-rc2/);assert.match(lv.stdout,/97c12b4b3a30da846df0acb6ea9bedffa21428ea/)});
  const libs=[join(mathlib,'.lake/build/lib/lean'),...readdirSync(join(mathlib,'.lake/packages')).sort().map(x=>join(mathlib,'.lake/packages',x,'.lake/build/lib/lean')).filter(existsSync)];
  const tactic=first.result.tactic;
  assert.ok(['grind','omega','linarith'].includes(tactic));
  const proof='import Mathlib.Tactic.Linarith\ntheorem axiom_site_dojo_smoke (a b cap : Nat) (h : a + b ≤ cap) : a ≤ cap ∧ b ≤ cap := by '+tactic+'\n#print axioms axiom_site_dojo_smoke\n';
  const native=spawnSync(lean,['--stdin'],{cwd:mathlib,input:proof,encoding:'utf8',env:{...env,LEAN_PATH:libs.join(':')},timeout:90000,maxBuffer:65536});
  check('independent native Lean exact learner tactic theorem audit',()=>{assert.equal(native.status,0,JSON.stringify({stderr:native.stderr,stdout:native.stdout,error:String(native.error||'')}));assert.equal(native.stderr.trim(),'');assert.doesNotMatch(native.stdout,/sorryAx|warning:|error:/);assert.match(native.stdout,/depends on axioms: \[propext, Classical.choice, Quot.sound\]/);assert.equal(first.receipt.proofVerified,false)});
  check('original shared compact artifact bytes unchanged',()=>assert.deepEqual(Object.fromEntries(Object.keys(CORE_PINS).map(n=>[n,hash(readFileSync(join(coreDir,n)))])),before));
  console.log(JSON.stringify({checks:passed.length,passed,actualProposal:first.result,actualDistinctInstances:[first.instance.instanceId,second.instance.instanceId],receipt:first.receipt,
    nativeVerification:{status:native.status,stdout:native.stdout.trim(),leanVersion:lv.stdout.trim(),mathlibCommit:git.stdout.trim(),proofSha256:hash(proof),separateFromRuntimeReceipt:true},
    network:'no network calls in test or runtime',persistentScope:'private temporary SQLite, historical replay, removed after tests',
    scope:'offline research fixture only; no real auth/site rollout/license/model training or production execution'},null,2));
} finally {if(r)r.close();rmSync(temp,{recursive:true,force:true})}
