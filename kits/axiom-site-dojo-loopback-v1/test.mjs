import assert from 'node:assert/strict';
import {mkdtempSync,rmSync,readFileSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import {request as httpRequest} from 'node:http';
import {OfflineRegistry,sampleManifests,FIXTURE_HASH} from '../axiom-site-dojo-runtime-v1/registry.mjs';
import {startLoopbackHost,createLoopbackAdapter,VERSION,READINESS_FIXTURE} from './host.mjs';

const temp=mkdtempSync(join(tmpdir(),'axiom-local-loopback-test-'));
const db=join(temp,'local.sqlite'),m=sampleManifests(),sites=Object.keys(m);
const owner=name=>['rmi','gardenia','cina'].includes(name)?'synthetic-owner-b':'synthetic-owner-a';
const passed=[];const check=async(name,fn)=>{await fn();passed.push(name)};
const open=()=>new OfflineRegistry({statePath:db,coreDir:join(temp,'no-model-runtime'),pythonPath:process.execPath});
let registry=open(),hosts={},sessions={},adapters={};
const status=(site,id,extra={})=>{const c=site.components[0],a=c.capabilities[0];
  return {version:site.version,requestId:id,siteId:site.siteId,sourceRevision:site.sourceRevision,
    page:c.page,component:c.component,capability:a.id,kind:'status',inputs:site.siteId===m.axiom.siteId?{fixture:FIXTURE_HASH}:{},evidence:[],...extra}};
const ready=(site,id,extra={})=>({version:VERSION,siteId:site.siteId,sourceRevision:site.sourceRevision,requestId:id,fixture:READINESS_FIXTURE,...extra});
function raw(base,path,body,headers={},method='POST'){
  const bytes=typeof body==='string'?body:JSON.stringify(body);
  const port=Number(base.split(':').at(-1));
  return new Promise((resolve,reject)=>{
    const x=httpRequest({host:'127.0.0.1',port,path,method,agent:false,headers:{'Content-Type':'application/json','Content-Length':Buffer.byteLength(bytes),...headers}},
      res=>{const parts=[];res.on('data',d=>parts.push(d));res.on('end',()=>{try{resolve({httpStatus:res.statusCode,body:JSON.parse(Buffer.concat(parts).toString()),headers:res.headers})}catch(e){reject(e)}});res.on('error',reject)});
    x.setTimeout(5000,()=>x.destroy(Error('test timeout')));x.on('error',reject);x.end(bytes);
  });
}
const noWorker=()=>{for(const name of sites)assert.equal(registry.snapshot(sessions[name]).instances.length,0)};
async function startAll(){
  for(const name of sites){
    assert.equal(registry.approveSite(owner(name),JSON.stringify(m[name])).status,'approved');
    sessions[name]=registry.openLocalSession(m[name].siteId,owner(name));
    hosts[name]=await startLoopbackHost({registry,session:sessions[name],manifest:m[name]});
    adapters[name]=createLoopbackAdapter(hosts[name].baseURL);
  }
}
async function closeAll(){await Promise.all(Object.values(hosts).map(x=>x.close()));hosts={};adapters={};sessions={}}
try{
  await startAll();
  await check('seven actual IPv4 loopback listeners, distinct approved Dojos',()=>{assert.equal(new Set(Object.values(hosts).map(x=>x.baseURL)).size,7);
    for(const h of Object.values(hosts))assert.match(h.baseURL,/^http:\/\/127\.0\.0\.1:\d+$/);
    assert.equal(new Set(sites.map(x=>registry.snapshot(sessions[x]).dojoId)).size,7)});
  await check('host rejects wrong opaque token or manifest binding',async()=>{
    await assert.rejects(startLoopbackHost({registry,session:{},manifest:m.gather}));
    await assert.rejects(startLoopbackHost({registry,session:sessions.gather,manifest:m.cina}));
    assert.throws(()=>createLoopbackAdapter('https://example.invalid'));
    assert.throws(()=>createLoopbackAdapter('http://0.0.0.0:1234'));
  });
  const initial={},readiness={};
  for(const name of sites){
    await check('actual status no execution '+name,async()=>{
      const x=await adapters[name].status(status(m[name],'same-id'));initial[name]=x.body;
      assert.equal(x.httpStatus,200);assert.equal(x.body.speaker,'site-dojo-controller');
      assert.equal(x.body.siteId,m[name].siteId);assert.equal(x.body.status,'unavailable');
      assert.equal(x.body.execution,'none');assert.equal(x.body.proofVerified,false);
      assert.equal(x.body.productionAuthorized,false);assert.equal(x.body.evidence,null);
      assert.match(x.body.boundaryReceiptHash,/^[0-9a-f]{64}$/);
      for(const k of ['instance','result','contract','tactic','principalId','credential'])assert(!Object.hasOwn(x.body,k));
    });
    await check('actual admitted synthetic readiness and clarify '+name,async()=>{
      const x=await adapters[name].readiness(ready(m[name],'same-id'));readiness[name]=x.body;
      assert.equal(x.httpStatus,200);assert.equal(x.body.siteId,m[name].siteId);
      assert.equal(x.body.status,'needs_clarification');assert.equal(x.body.execution,'none');
      assert.equal(x.body.evidence.fixture,READINESS_FIXTURE);assert.equal(x.body.evidence.fixtureOnly,true);
      assert.equal(x.body.evidence.checked.length,1);assert.equal(x.body.evidence.checked[0].fact,'synthetic-sum');
      assert.equal(x.body.evidence.checked[0].valueDigest,'4a44dc15364204a80fe80e9039455cc1608281820fe2b24f1e5233ade6af1dd5');
      assert.equal(x.body.evidence.checked[0].sources[0].claimReceipt,'fixture-claim');
      assert.deepEqual(x.body.evidence.missing,[{nodeId:'site-readiness',premise:'real-site-approval'}]);
      assert.equal(x.body.evidence.heldCount,0);assert.equal(x.body.evidence.runtimeStatus,'unavailable');
      assert(!JSON.stringify(x.body).includes('synthetic-producer'));assert(!JSON.stringify(x.body).includes('bindings'));
    });
  }
  await check('all 42 crossed actual HTTP site payloads denied',async()=>{
    for(const a of sites)for(const b of sites)if(a!==b){
      const x=await adapters[a].status(status(m[b],'wrong-site'));assert.equal(x.httpStatus,403);
      const y=await adapters[a].readiness(ready(m[b],'wrong-site'));assert.equal(y.httpStatus,403)
    }
  });
  await check('same external IDs isolated across sites and reserved readiness namespace',()=>{
    for(const n of sites){const s=registry.snapshot(sessions[n]);assert.equal(s.requestCount,2);assert.equal(s.proposalCount,0)}
    assert.equal(new Set(Object.values(initial).map(x=>x.boundaryReceiptHash)).size,7);
    assert.equal(new Set(Object.values(readiness).map(x=>x.boundaryReceiptHash)).size,7);
    assert.notEqual(initial.gather.boundaryReceiptHash,readiness.gather.boundaryReceiptHash)
  });
  await check('exact status and readiness replay no new instance',async()=>{
    const x=await adapters.gather.status(status(m.gather,'same-id'));const y=await adapters.gather.readiness(ready(m.gather,'same-id'));
    assert.equal(x.body.replayed,true);assert.equal(y.body.replayed,true);
    assert.equal(x.body.summaryHash,initial.gather.summaryHash);assert.equal(y.body.summaryHash,readiness.gather.summaryHash);
    assert.equal(registry.snapshot(sessions.gather).requestCount,2);noWorker()
  });
  await check('same site status request ID changed revision collision',async()=>{
    const x=await adapters.gather.status(status(m.gather,'same-id',{sourceRevision:'a'.repeat(64)}));
    assert.equal(x.httpStatus,409);assert.equal(x.body.reason,'request_id_collision');
  });
  await check('new stale revision gets explicit nonexecuted status',async()=>{
    const x=await adapters.gather.status(status(m.gather,'stale',{sourceRevision:'a'.repeat(64)}));
    assert.equal(x.httpStatus,200);assert.equal(x.body.status,'stale');assert.equal(x.body.execution,'none');
  });
  await check('reserved internal ID cannot be submitted externally',async()=>{
    assert.equal((await adapters.gather.status(status(m.gather,'ready:same-id'))).httpStatus,400)
  });
  await check('unsupported readiness fixture and stale revision deny',async()=>{
    assert.equal((await adapters.gather.readiness(ready(m.gather,'bad',{fixture:'arbitrary'}))).httpStatus,400);
    assert.equal((await adapters.gather.readiness(ready(m.gather,'bad',{sourceRevision:'b'.repeat(64)}))).httpStatus,409)
  });
  await check('client owner/auth flags and arbitrary note/graph/receipt admission rejected',async()=>{
    for(const q of [status(m.gather,'bad',{ownerId:'synthetic-owner-a'}),status(m.gather,'bad',{authenticated:true}),status(m.gather,'bad',{trustedHostContext:{authorized:true}})])
      assert.equal((await adapters.gather.status(q)).httpStatus,400);
    for(const q of [ready(m.gather,'bad',{graph:{}}),ready(m.gather,'bad',{noteIds:['fake']}),ready(m.gather,'bad',{receipt:{}})])
      assert.equal((await adapters.gather.readiness(q)).httpStatus,400)
  });
  await check('no Neo endpoint, proposal kind or raw prompt route',async()=>{
    for(const p of ['/neo','/dispatch','/worker','/register','/v1/status?x=1'])assert.equal((await raw(hosts.axiom.baseURL,p,status(m.axiom,'bad'))).httpStatus,404);
    assert.equal((await adapters.axiom.status(status(m.axiom,'bad',{kind:'proposal'}))).httpStatus,400);
    assert.equal((await adapters.gather.status(status(m.gather,'bad',{inputs:{prompt:'not an approved task'}}))).httpStatus,409);
    noWorker()
  });
  await check('Host spoof, browser Origin, cookies, auth and forwarding headers denied',async()=>{
    for(const headers of [{Host:'example.invalid'},{Origin:'https://example.invalid'},{Cookie:'fake=1'},{Authorization:'Bearer fake'},{'X-Forwarded-For':'203.0.113.1'},{'X-Site-Id':'gather-offline'}])
      assert.equal((await raw(hosts.gather.baseURL,'/v1/status',status(m.gather,'bad'),headers)).httpStatus,403)
  });
  await check('POST JSON only, bounded body and malformed JSON rejected',async()=>{
    assert.equal((await raw(hosts.gather.baseURL,'/v1/status',status(m.gather,'bad'),{},'GET')).httpStatus,405);
    assert.equal((await raw(hosts.gather.baseURL,'/v1/status',status(m.gather,'bad'),{'Content-Type':'text/plain'})).httpStatus,415);
    assert.equal((await raw(hosts.gather.baseURL,'/v1/status','{')).httpStatus,400);
    assert.equal((await raw(hosts.gather.baseURL,'/v1/status',' '.repeat(17000))).httpStatus,413);
  });
  await check('no CORS and no cached status',async()=>{
    const x=await raw(hosts.gather.baseURL,'/v1/status',status(m.gather,'same-id'));
    assert.equal(x.headers['access-control-allow-origin'],undefined);assert.equal(x.headers['cache-control'],'no-store')
  });
  const before=Object.fromEntries(sites.map(n=>[n,registry.snapshot(sessions[n])]));
  noWorker();await closeAll();registry.close();registry=open();await startAll();
  await check('actual listener restart reopens same seven logical Dojos and state',()=>{
    for(const name of sites)assert.deepEqual(registry.snapshot(sessions[name]),before[name])
  });
  await check('actual HTTP status/readiness stable historical replay after restart',async()=>{
    for(const name of sites){
      const x=await adapters[name].status(status(m[name],'same-id'));
      const y=await adapters[name].readiness(ready(m[name],'same-id'));
      assert.equal(x.body.replayed,true);assert.equal(y.body.replayed,true);
      assert.equal(x.body.summaryHash,initial[name].summaryHash);assert.equal(y.body.summaryHash,readiness[name].summaryHash);
      assert.deepEqual(registry.snapshot(sessions[name]),before[name]);
    }
  });
  await check('only synthetic metadata persisted, no direct worker records',()=>{noWorker();
    const data=readFileSync(db);assert(!data.includes(Buffer.from('not an approved task')));assert(!data.includes(Buffer.from('trustedHostContext')))
  });
  console.log(JSON.stringify({checks:passed.length,passed,sites,distinctDojoCount:7,orderedWrongSitePairs:42,
    actualCrossedHTTPRequests:84,readinessExample:readiness.gather,statusExample:initial.gather,
    workerInstances:0,actualLearnedInference:false,productionAuthorized:false,networkScope:'actual local IPv4 loopback fixture sockets only; no outbound service calls',
    status:'verified_synthetic_loopback_only',state:'isolated private SQLite; removed after close'},null,2));
}finally{await closeAll();registry.close();rmSync(temp,{recursive:true,force:true})}
