import assert from 'node:assert/strict';
import {mkdtempSync,chmodSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve} from 'node:path';
import {startGatherFixture,OWNER} from './consumer.mjs';
const gatherRoot=resolve(process.argv[2]||'');
const dir=mkdtempSync(join(tmpdir(),'gather-consumer-'));chmodSync(dir,0o700);
const cfg={gatherRoot,statePath:join(dir,'registry.db'),coreDir:join(dir,'unavailable-core'),pythonPath:join(dir,'unavailable-python')};
let host;const checks=[];
async function test(name,fn){await fn();checks.push(name)}
try{
 await test('no approval fails closed',async()=>assert.equal((await startGatherFixture(cfg)).status,'blocked'));
 await test('wrong owner fails closed',async()=>assert.equal((await startGatherFixture({...cfg,approved:true,ownerId:'wrong'})).status,'blocked'));
 await test('wrong site fails closed',async()=>assert.equal((await startGatherFixture({...cfg,approved:true,siteId:'axiom-research-offline'})).status,'blocked'));
 host=await startGatherFixture({...cfg,approved:true,ownerId:OWNER});
 let first;
 await test('actual Gather GET uses actual Matrix scoped Dojo status and checked evidence',async()=>{const r=await fetch(host.baseURL+'/api/ai');assert.equal(r.status,200);first=await r.json();assert.equal(first.schema,'gather.dojo.v1');assert.equal(first.provider,'dojo');assert.equal(first.available,false);assert.equal(first.reason,'runtime_unqualified');assert.equal(first.localFixture.connectedLocalStatus,true);assert.equal(first.localFixture.runtimeStatus,'unavailable');assert.equal(first.localFixture.speaker,'Dojo');assert.equal(first.localFixture.speakerId,host.dojoId);assert.equal(first.localFixture.siteId,'gather-offline');assert.equal(first.localFixture.checkedEvidence.length,1);assert.equal(first.localFixture.checkedEvidence[0].fact,'fixed-sum');assert.equal(first.localFixture.productionAuthorized,false);assert.equal(first.localFixture.syntheticOnly,true);assert.equal(r.headers.get('cache-control'),'no-store');assert.ok(Object.values(first.capabilities).every(v=>v===false));assert.equal(host.inspect().requestCount,1);assert.equal(host.inspect().tasks.length,0)});
 await test('original manual controls intact',()=>assert.deepEqual(Object.keys(first.manualControls),['chat','producer','artwork','documents']));
 await test('original exact POST handler remains 503 for unsupported AI',async()=>{const r=await fetch(host.baseURL+'/api/ai',{method:'POST',headers:{'content-type':'application/json'},body:JSON.stringify({prompt:'untrusted arbitrary text',provider:'external'})});assert.equal(r.status,503);assert.equal((await r.json()).code,'dojo_unavailable');assert.equal(host.inspect().requestCount,1)});
 await test('actual geo gate rejects non-US in fixture',async()=>{const r=await fetch(host.baseURL+'/api/ai',{headers:{'x-fixture-country':'CA'}});assert.equal(r.status,451);assert.equal((await r.json()).code,'US_ONLY');assert.equal(host.inspect().requestCount,1)});
 await test('wrong-site/owner headers cannot select scope',async()=>{for(const h of [{'x-site-id':'axiom-research-offline'},{'x-owner-id':'wrong'}])assert.equal((await fetch(host.baseURL+'/api/ai',{headers:h})).status,403);assert.equal(host.inspect().requestCount,1)});
 await test('origin and credential headers cannot access fixture',async()=>{for(const h of [{origin:'https://example.invalid'},{authorization:'fake'},{cookie:'fake=1'}])assert.equal((await fetch(host.baseURL+'/api/ai',{headers:h})).status,403)});
 await test('no direct Neo route or query authority',async()=>{for(const path of ['/neo','/api/ai?site=other','/api/ai?owner=other'])assert.equal((await fetch(host.baseURL+path)).status,403)});
 await test('no arbitrary method dispatch',async()=>{const r=await fetch(host.baseURL+'/api/ai',{method:'PUT'});assert.equal(r.status,405);assert.equal(host.inspect().requestCount,1)});
 await test('same approved identity across restart',async()=>{const prior=host.inspect();await host.close();host=await startGatherFixture({...cfg,approved:true});assert.deepEqual(host.inspect(),prior);const r=await fetch(host.baseURL+'/api/ai');const b=await r.json();assert.equal(b.localFixture.speakerId,first.localFixture.speakerId);assert.equal(b.localFixture.evidenceSummaryHash,first.localFixture.evidenceSummaryHash);assert.equal(host.inspect().requestCount,1)});
 console.log(JSON.stringify({node:process.version,passed:checks.length,checks,actualHttp:true,exactGatherRoute:true,syntheticOnly:true,modelCalls:0,productionAuthorized:false},null,2));
}finally{if(host?.status==='started')await host.close();rmSync(dir,{recursive:true,force:true})}
