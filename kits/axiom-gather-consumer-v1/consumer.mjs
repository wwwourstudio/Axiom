// Isolated synthetic Gather consumer; no production route change.
import {readFileSync} from 'node:fs';
import {join} from 'node:path';
import {createHash} from 'node:crypto';
import {createServer} from 'node:http';
import vm from 'node:vm';
import {OfflineMatrix} from '../axiom-matrix-hierarchy-v1/matrix.mjs';
import {sampleManifests} from '../axiom-site-dojo-runtime-v1/registry.mjs';
import {claimBinding} from '../../integrations/website-orchestration-v1/evidence-frontier.mjs';
export const GATHER_REVISION='fa803a9e054c613b88f7aabcb38e2b1bd1fa092f';
const pins={'api/ai.js':'aed4ecbd9d61a99f254e1cf99938e154404e7d56','lib/ai.js':'f7b0d1398776dfb945fb18824d1d0435f3be9024','lib/dojo-ai.js':'9b915e066d233a9dbdf3371c60d61a1ffd7af44a','lib/geo.js':'0056279b4e0774cb6ef080adacc070eb99e8840f','lib/client-ip.js':'6e8e2566de94ba66255e2c9c018a206bc1286648'};
const hash=x=>createHash('sha256').update(JSON.stringify(x)).digest('hex');
const canon=x=>JSON.parse(JSON.stringify(x,(_,v)=>v&&typeof v==='object'&&!Array.isArray(v)?Object.fromEntries(Object.keys(v).sort().map(k=>[k,v[k]])):v));
export const OWNER='synthetic-gather-owner';
const manifest=sampleManifests().gather;
function loadPinned(root,p,imports){
 const bytes=readFileSync(join(root,p));
 if(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex')!==pins[p])throw Error('Pinned Gather source changed: '+p);
 const module={exports:{}};
 vm.runInNewContext('(function(require,module,exports){'+bytes.toString('utf8')+'\n})',{process:Object.freeze({env:Object.freeze({GEO_COUNTRY_HEADER:'x-fixture-country',GATHER_ALLOW_COUNTRY:'US'})})},{filename:p,timeout:1000})(
  name=>{if(!Object.hasOwn(imports,name))throw Error('Unapproved fixture import');return imports[name]},module,module.exports);
 return module.exports;
}
const blocked=()=>({status:'blocked',reason:'no_approved_local_binding',productionAuthorized:false});
function validSummary(r,dojoId,kind){
 if(!r||r.speaker!=='Dojo'||r.speakerId!==dojoId||r.siteId!==manifest.siteId||r.kind!==kind||r.execution!=='none'||r.proofVerified!==false||r.productionAuthorized!==false)return false;
 const {summaryHash,...base}=r;return summaryHash===hash(base);
}
// The host, not request JSON/headers, explicitly approves exactly one synthetic
// Gather binding. Authorization here is process-local fixture control only.
export async function startGatherFixture({gatherRoot,statePath,coreDir,pythonPath,approved=false,ownerId=OWNER,siteId=manifest.siteId}){
 if(approved!==true||ownerId!==OWNER||siteId!==manifest.siteId)return blocked();
 const receipts=new Map();
 const matrix=new OfflineMatrix({statePath,coreDir,pythonPath,readReceipt:id=>receipts.get(id)});
 let server;
 try{
  const approval=matrix.approveSite(OWNER,manifest);
  const opened=matrix.openSite(manifest.siteId,OWNER);
  if(approval.status!=='approved'||!opened){matrix.close();return blocked()}
  const {hostToken,site}=opened;
  const scope={siteId:manifest.siteId,principalId:OWNER,dojoId:approval.dojoId,manifestDigest:hash(canon(manifest))};
  const node={id:'fixed-sum',kind:'documentation',goal:'synthetic-arithmetic',claim:hash('2+3+5=10'),producer:'fixture-producer',deps:[],required:[],childOf:null};
  const draft={id:'gather-local-status',revision:0,nodes:[node],premises:[],checks:[],failures:[]};
  const value=[2,3,5].reduce((a,b)=>a+b,0);
  if(BigInt(value)!==2n+3n+5n||value!==10)throw Error('Independent synthetic check failed');
  const shared={...scope,graphId:draft.id,checker:'fixture-independent-checker',artifact:hash({values:[2,3,5],value})};
  receipts.set('fixed-claim',{...shared,id:'fixed-claim',type:'claim',node:node.id,binding:claimBinding(scope,draft,node,[],[]),outcome:'verified'});
  receipts.set('fixed-note',{...shared,id:'fixed-note',type:'worker-note',node:node.id,producer:node.producer,claimReceipt:'fixed-claim',fact:'fixed-sum',value:hash(value),outcome:'verified'});
  const graph={...draft,checks:['fixed-claim']};
  const dojo=loadPinned(gatherRoot,'lib/dojo-ai.js',{});
  const ip=loadPinned(gatherRoot,'lib/client-ip.js',{});
  const geo=loadPinned(gatherRoot,'lib/geo.js',{'./client-ip':ip});
  // Execute exact real lib/ai module; inactive imports are deliberately inert and
  // unreachable in this fixture. Its existing handleAI remains unchanged.
  const lib=loadPinned(gatherRoot,'lib/ai.js',{'./dojo-ai':dojo,'./gemini':Object.freeze({redactSecrets:()=>{throw Error('Inactive import')}}),'./db':Object.freeze({})});
  let count=0;
  function status(){
   const base=lib.status();
   const c=manifest.components[0],cap=c.capabilities[0];
   const q={version:manifest.version,requestId:'gather-local-'+(++count),siteId:manifest.siteId,sourceRevision:manifest.sourceRevision,page:c.page,component:c.component,capability:cap.id,kind:'status',inputs:{},evidence:[]};
   const s=site.status(q);
   const n=matrix.summarizeCheckedNotes(hostToken,graph,['fixed-note']);
   if(!validSummary(s,approval.dojoId,'status')||s.status!=='unavailable'||!validSummary(n,approval.dojoId,'checked-notes')||n.status!=='summary'||n.payload.checked.length!==1)return base;
   // No runtime capability is promoted: exact original available/capabilities
   // stay false. Readiness evidence is a separate synthetic-only observation.
   return {...base,localFixture:{syntheticOnly:true,productionAuthorized:false,connectedLocalStatus:true,
    siteId:manifest.siteId,speaker:s.speaker,speakerId:s.speakerId,sourceRevision:q.sourceRevision,
    runtimeStatus:s.status,statusSummaryHash:s.summaryHash,checkedEvidence:n.payload.checked.map(x=>({fact:x.fact,valueDigest:x.valueDigest})),evidenceSummaryHash:n.summaryHash}};
  }
  const route=loadPinned(gatherRoot,'api/ai.js',{'../lib/ai':{...lib,status},'../lib/geo':geo});
  let host;
  server=createServer({maxHeaderSize:4096},async(req,res)=>{
   if(req.socket.remoteAddress!=='127.0.0.1'||req.headers.host!==host||req.url!=='/api/ai'||
    Object.keys(req.headers).some(k=>['origin','authorization','cookie','forwarded','x-site-id','x-owner-id'].includes(k)||k.startsWith('x-forwarded-'))){
    res.statusCode=403;res.end('Blocked synthetic fixture');return;
   }
   // Request content is never consumed by the local Dojo. Existing POST denial
   // remains the original exact Gather route/handler.
   try{await route(req,res)}catch{if(!res.headersSent){res.statusCode=503;res.end('Fixture unavailable')}else res.destroy()}
  });
  server.requestTimeout=3000;server.headersTimeout=3000;server.keepAliveTimeout=1000;server.maxRequestsPerSocket=1;
  await new Promise((resolve,reject)=>{server.once('error',reject);server.listen(0,'127.0.0.1',()=>{server.off('error',reject);resolve()})});
  host='127.0.0.1:'+server.address().port;
  return Object.freeze({status:'started',baseURL:'http://'+host,dojoId:approval.dojoId,
    inspect:()=>matrix.inspect(hostToken),
    close:async()=>{await new Promise((resolve,reject)=>server.close(e=>e?reject(e):resolve()));matrix.close()}});
 }catch(e){if(server?.listening)await new Promise(resolve=>server.close(resolve));matrix.close();throw e}
}
