import assert from 'node:assert/strict';
import {mkdtempSync,chmodSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join,resolve} from 'node:path';
import {createHash} from 'node:crypto';
import {createGatherStaticFixture} from './static-fixture.mjs';
const d=mkdtempSync(join(tmpdir(),'gather-static-host-'));chmodSync(d,0o700);
const cfg={gatherRoot:resolve(process.argv[2]),statePath:join(d,'state.db'),coreDir:join(d,'unavailable'),pythonPath:join(d,'unavailable-python')};
const sha=x=>createHash('sha256').update(x).digest('hex');
const checks=[];async function test(n,f){await f();checks.push(n)}
let host;
try{
 await test('missing approval blocked',async()=>assert.equal((await createGatherStaticFixture(cfg)).status,'blocked'));
 await test('wrong owner blocked',async()=>assert.equal((await createGatherStaticFixture({...cfg,approved:true,ownerId:'wrong'})).status,'blocked'));
 await test('wrong site blocked',async()=>assert.equal((await createGatherStaticFixture({...cfg,approved:true,siteId:'cina-offline'})).status,'blocked'));
 host=await createGatherStaticFixture({...cfg,approved:true});
 assert.equal(host.status,'started');
 await test('only two operations',()=>assert.deepEqual(Object.keys(host.site),['preview','approve']));
 await test('unsupported and arbitrary brief denied',()=>{for(const x of [{target:'video'},{target:'logo'},{target:'overlay',title:'CUSTOM'},{target:'overlay',siteId:'other'}])assert.equal(host.site.preview(x).status,'blocked')});
 const a=host.site.preview({target:'overlay'});
 await test('exact reviewed overlay and Dojo-only identity',()=>{assert.equal(a.status,'preview');assert.equal(a.speaker,'Dojo');assert.equal(a.siteId,'gather-offline');assert.equal(a.productionAuthorized,false);assert.equal(a.syntheticOnly,true);assert.equal(a.assetHash,'90b9727775b068d3b7058a3cc0d2eb15db5054f416e07a71300afb8978d6c3c3');assert.equal(sha(a.svg),a.assetHash);assert.equal(a.width,1280);assert.equal(a.height,720);assert.match(a.checkedSummaryHash,/^[0-9a-f]{64}$/)});
 const proof=x=>({target:x.target,previewId:x.previewId,approvalDigest:x.approvalDigest,approved:true});
 await test('explicit approval required',()=>{assert.equal(host.site.approve({...proof(a),approved:false}).status,'blocked');assert.equal(host.site.approve({...proof(a),assetHash:a.assetHash}).status,'blocked')});
 await test('forged digest blocked',()=>assert.equal(host.site.approve({...proof(a),approvalDigest:'a'.repeat(64)}).status,'blocked'));
 const b=host.site.preview({target:'backdrop'});
 await test('actual distinct reviewed backdrop',()=>{assert.equal(b.status,'preview');assert.equal(b.assetHash,'b2acbf763863fcecea1f0771f4b90dadf663180f2d693496bf5a4578494196e0');assert.equal(sha(b.svg),b.assetHash);assert.notEqual(a.previewId,b.previewId);assert.equal(a.speakerId,b.speakerId)});
 await test('previous preview and target substitution denied',()=>{assert.equal(host.site.approve(proof(a)).status,'blocked');assert.equal(host.site.approve({...proof(b),target:'overlay'}).status,'blocked')});
 await test('exact explicit current approval preserves bytes',()=>{const r=host.site.approve(proof(b));assert.deepEqual(r,{...b,status:'approved-local-candidate'});assert.equal(r.productionAuthorized,false)});
 await test('approval replay blocked',()=>assert.equal(host.site.approve(proof(b)).status,'blocked'));
 const c=host.site.preview({target:'overlay'});
 const old=host.site;host.close();host=await createGatherStaticFixture({...cfg,approved:true});
 await test('restart same Dojo, old facade and approval retired',()=>{assert.equal(old.preview({target:'overlay'}).status,'blocked');assert.equal(host.site.approve(proof(c)).status,'blocked');const n=host.site.preview({target:'overlay'});assert.equal(n.speakerId,c.speakerId);assert.notEqual(n.previewId,c.previewId);assert.equal(n.assetHash,c.assetHash)});
 console.log(JSON.stringify({node:process.version,passed:checks.length,checks,actualReviewedStaticAssets:2,modelCalls:0,productionAuthorized:false},null,2));
}finally{host?.close();rmSync(d,{recursive:true,force:true})}
