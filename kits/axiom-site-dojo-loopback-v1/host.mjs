// Synthetic research-only loopback transport. No production auth or live site service.
import { createServer, request as httpRequest } from 'node:http';
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';

const pins=[
  ['../axiom-site-dojo-runtime-v1/registry.mjs','6a545fc97c48ec0ff45cd92cb0d497504c3d2d5d'],
  ['../axiom-site-v1/contract.mjs','6e659b54f05b3a14321274c1fd4c9c292a6c550a'],
  ['../../integrations/website-orchestration-v1/evidence-frontier.mjs','67051edd3748fbe1fc14f15ca339de0d79cfa78c'],
  ['../../integrations/website-orchestration-v1/plan.mjs','8a8cc594812141a3898c90b6dbae5e2450cc3cf5']
];
for(const [path,expected] of pins){
  const bytes=readFileSync(new URL(path,import.meta.url));
  if(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex')!==expected)throw Error('Pinned dependency changed');
}
const {sampleManifests,FIXTURE_HASH}=await import(new URL(pins[0][0],import.meta.url).href);
const {createEvidencePlanner}=await import(new URL(pins[2][0],import.meta.url).href);
export const VERSION='axiom.site-dojo.loopback-fixture.v1';
export const READINESS_FIXTURE='synthetic-arithmetic-readiness-v1';
const LIMIT=16384;
const canonical=x=>JSON.stringify(x,(_,v)=>v&&typeof v==='object'&&!Array.isArray(v)?
  Object.fromEntries(Object.keys(v).sort().map(k=>[k,v[k]])):v);
const hash=x=>createHash('sha256').update(canonical(x)).digest('hex');
const exact=(x,keys)=>!!x&&typeof x==='object'&&!Array.isArray(x)&&Object.keys(x).length===keys.length&&keys.every(k=>Object.hasOwn(x,k));
const id=x=>typeof x==='string'&&/^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$/.test(x);
const digest=x=>typeof x==='string'&&/^[a-f0-9]{64}$/.test(x);
const deny=reason=>({version:VERSION,status:'blocked',reason,execution:'none',productionAuthorized:false});
const supportedStatus=new Set(['available','unavailable','blocked','unsupported','stale','missing_evidence']);
const requestKeys=['version','requestId','siteId','sourceRevision','page','component','capability','kind','inputs','evidence'];
const receiptKeys=['version','requestId','siteId','principalId','sourceRevision','capability','status','disposition','checkerId','evidenceIds','resultHash'];
function statusRequest(m,requestId) {
  const c=m.components[0],a=c.capabilities[0];
  return {version:m.version,requestId,siteId:m.siteId,sourceRevision:m.sourceRevision,page:c.page,component:c.component,capability:a.id,kind:'status',
    inputs:m.siteId===sampleManifests().axiom.siteId?{fixture:FIXTURE_HASH}:{},evidence:[]};
}
function verifyNonExecution(result,q,scope) {
  const r=result.contract?.receipt;
  if(!supportedStatus.has(result.status)||result.instance!==null||result.receipt!==null||result.result!==null||
     !exact(r,receiptKeys)||r.version!==q.version||r.requestId!==q.requestId||r.siteId!==scope.siteId||
     r.principalId!==scope.principalId||r.sourceRevision!==q.sourceRevision||r.capability!==q.capability||
     r.status!==result.status||r.disposition!=='not_executed'||r.checkerId!=='site-contract-v1'||
     !Array.isArray(r.evidenceIds)||r.evidenceIds.length!==0||r.resultHash!==null) return null;
  return hash(r);
}
// Host-owned synthetic artifact. Actual deterministic producer, separately evaluated checker;
// neither called Neo output or real-site readiness. HTTP never admits graphs, receipts or source.
function makeFixture(registry,session,scope) {
  const values=Object.freeze([2,3,5]);
  const proposed=values.reduce((a,b)=>a+b,0);
  const independentlyChecked=Number.isSafeInteger(proposed)&&BigInt(proposed)===BigInt(values[0])+BigInt(values[1])+BigInt(values[2])&&proposed===10;
  if(!independentlyChecked) throw Error('Synthetic checker failed');
  const scopeFields={siteId:scope.siteId,principalId:scope.principalId,dojoId:scope.dojoId,manifestDigest:scope.manifestDigest};
  const receipts=new Map(),graphId='loopback-readiness';
  const artifact=hash({fixture:READINESS_FIXTURE,values,proposed,checker:'arithmetic-independent-v1'});
  const node=(id,goal,claim,deps=[],required=[])=>({id,kind:'documentation',goal,claim,producer:'synthetic-producer',deps,required,childOf:null});
  const draft={id:graphId,revision:0,nodes:[
    node('fixture-check','synthetic-arithmetic',hash({fixture:READINESS_FIXTURE,claim:'fixed arithmetic sum equals ten'})),
    node('site-readiness','site-readiness',hash({fixture:READINESS_FIXTURE,claim:'real site scope still needs independent authorization'}),['fixture-check'],['real-site-approval'])
  ],premises:[],checks:[],failures:[]};
  const planner=createEvidencePlanner({registry,readReceipt:id=>receipts.get(id)});
  const before=planner.review(session,draft);
  if(before.status!=='proposed'||!digest(before.bindings?.['fixture-check']))throw Error('Synthetic frontier rejected');
  receipts.set('fixture-claim',Object.freeze({...scopeFields,id:'fixture-claim',graphId,type:'claim',node:'fixture-check',
    outcome:'verified',binding:before.bindings['fixture-check'],checker:'arithmetic-independent-v1',artifact}));
  receipts.set('fixture-note',Object.freeze({...scopeFields,id:'fixture-note',graphId,type:'worker-note',node:'fixture-check',
    producer:'synthetic-producer',checker:'arithmetic-independent-v1',fact:'synthetic-sum',value:hash(proposed),artifact,
    outcome:'verified',claimReceipt:'fixture-claim'}));
  const graph={...draft,checks:['fixture-claim']};
  const review=planner.review(session,graph);
  if(review.status!=='proposed'||review.frontier?.proposals.find(x=>x.nodeId==='site-readiness')?.action!=='needs_clarification')
    throw Error('Admitted fixture readiness gate failed');
  const summary=planner.summarize(session,graph,['fixture-note']);
  if(summary.status!=='summary'||summary.speaker!=='site-dojo-controller'||summary.checked.length!==1||
     summary.checked[0].valueDigest!==hash(proposed)||summary.checked[0].sources[0].sourceDigest!==artifact||
     summary.missing.length!==1||summary.missing[0].premise!=='real-site-approval')throw Error('Synthetic summary rejected');
  // Re-run authoritative controller on each read; only explicitly projected metadata leaves host.
  return ()=> {
    const s=planner.summarize(session,graph,['fixture-note']);
    if(s.status!=='summary'||s.speaker!=='site-dojo-controller'||s.execution!=='none'||s.productionAuthorized!==false)throw Error('No admitted summary');
    return {fixture:READINESS_FIXTURE,fixtureOnly:true,checked:s.checked.map(x=>({
      fact:x.fact,valueDigest:x.valueDigest,sources:x.sources.map(y=>({sourceDigest:y.sourceDigest,claimReceipt:y.claimReceipt}))
    })),heldCount:s.held.length,missing:s.missing.map(x=>({nodeId:x.nodeId,premise:x.premise}))};
  };
}
function summary(scope,q,kind,status,reason,boundaryHash,replayed,evidence) {
  const base={version:VERSION,speaker:'site-dojo-controller',audience:'bound-synthetic-loopback-only',
    siteId:scope.siteId,sourceRevision:q.sourceRevision,requestId:q.requestId,kind,status,reason,execution:'none',
    proofVerified:false,productionAuthorized:false,boundaryReceiptHash:boundaryHash,evidence};
  return {...base,summaryHash:hash(base),replayed:replayed===true};
}
async function readBody(req) {
  const length=req.headers['content-length'];
  if(typeof length!=='string'||!/^[0-9]{1,6}$/.test(length)||Number(length)>LIMIT||req.headers['transfer-encoding'])return null;
  let size=0;const bufs=[];
  for await(const chunk of req){size+=chunk.length;if(size>LIMIT)return null;bufs.push(chunk)}
  if(size!==Number(length))return null;
  try{return JSON.parse(Buffer.concat(bufs).toString('utf8'))}catch{return null}
}
function send(res,code,body) {
  const b=JSON.stringify(body);
  res.writeHead(code,{'Content-Type':'application/json; charset=utf-8','Content-Length':Buffer.byteLength(b),'Cache-Control':'no-store',
    'X-Content-Type-Options':'nosniff','Connection':'close'});
  res.end(b);
}
// The trusted local host supplies the already explicitly approved opaque session.
// Site/owner cannot be selected by a client. Only synthetic sample manifests admitted.
export async function startLoopbackHost({registry,session,manifest}) {
  const scope=registry.snapshot(session);
  if(!scope||scope.manifestDigest!==hash(manifest)||scope.siteId!==manifest.siteId||
     !Object.values(sampleManifests()).some(m=>hash(m)===hash(manifest)))throw Error('No approved synthetic site binding');
  const fixture=makeFixture(registry,session,scope);
  let authority;
  const server=createServer({maxHeaderSize:4096},async(req,res)=>{
    try{
      if(req.socket.remoteAddress!=='127.0.0.1'||req.headers.host!==authority||req.headers.origin!==undefined||
         req.headers.authorization!==undefined||req.headers.cookie!==undefined||
         Object.keys(req.headers).some(k=>k==='forwarded'||k.startsWith('x-forwarded-')||k==='x-site-id'||k==='x-owner-id'))
        return send(res,403,deny('loopback_fixture_only'));
      if(req.method!=='POST')return send(res,405,deny('post_only'));
      if(!['/v1/status','/v1/readiness'].includes(req.url))return send(res,404,deny('unknown_route'));
      if(req.headers['content-type']!=='application/json')return send(res,415,deny('json_only'));
      if(Number(req.headers['content-length'])>LIMIT)return send(res,413,deny('body_too_large'));
      const q=await readBody(req);
      if(!q)return send(res,400,deny('invalid_json'));
      if(q.siteId!==scope.siteId)return send(res,403,deny('wrong_site'));
      if(!id(q.requestId))return send(res,400,deny('invalid_request_id'));
      if(req.url==='/v1/status') {
        if(!exact(q,requestKeys)||q.kind!=='status')return send(res,400,deny('status_only_no_worker_dispatch'));
        const result=registry.dispatch(session,JSON.stringify(q)),b=verifyNonExecution(result,q,scope);
        if(!b||result.status==='blocked')return send(res,409,deny(result.reason==='request_id_collision'?'request_id_collision':'status_boundary_rejected'));
        return send(res,200,summary(scope,q,'status',result.status,result.reason,b,result.replayed,null));
      }
      if(!exact(q,['version','siteId','sourceRevision','requestId','fixture'])||q.version!==VERSION)
        return send(res,400,deny('fixed_readiness_schema_only'));
      if(q.sourceRevision!==manifest.sourceRevision)return send(res,409,deny('source_revision_changed'));
      if(q.fixture!==READINESS_FIXTURE)return send(res,400,deny('unsupported_readiness_fixture'));
      // Separate reserved internal request-ID namespace; external IDs cannot contain ':'.
      // Readiness is non-execution status bookkeeping, never a worker task.
      const inner=statusRequest(manifest,'ready:'+q.requestId);
      const result=registry.dispatch(session,JSON.stringify(inner)),b=verifyNonExecution(result,inner,scope);
      if(!b)return send(res,409,deny('readiness_boundary_rejected'));
      const evidence=fixture();
      return send(res,200,summary(scope,q,'readiness',evidence.missing.length?'needs_clarification':'synthetic_summary',
        'synthetic_evidence_only_real_site_unapproved',b,result.replayed,{...evidence,runtimeStatus:result.status}));
    }catch{if(!res.headersSent)send(res,500,deny('local_fixture_failed'));else res.destroy()}
  });
  server.requestTimeout=5000;server.headersTimeout=5000;server.keepAliveTimeout=1000;server.maxRequestsPerSocket=1;
  server.on('clientError',(_,socket)=>socket.destroy());
  await new Promise((resolve,reject)=>{server.once('error',reject);server.listen(0,'127.0.0.1',()=>{server.off('error',reject);resolve()})});
  const addr=server.address();
  if(!addr||addr.address!=='127.0.0.1'){server.close();throw Error('Loopback binding failed')}
  authority='127.0.0.1:'+addr.port;
  return Object.freeze({baseURL:'http://'+authority,
    close:()=>new Promise((resolve,reject)=>server.close(e=>e?reject(e):resolve()))});
}
// Local adapter, intentionally not a general URL client, no credentials or proxy.
export function createLoopbackAdapter(baseURL) {
  if(typeof baseURL!=='string'||!/^http:\/\/127\.0\.0\.1:[1-9][0-9]{0,4}$/.test(baseURL))throw Error('Loopback URL only');
  const port=Number(baseURL.split(':').at(-1));if(port>65535)throw Error('Invalid port');
  const call=(path,q)=>new Promise((resolve,reject)=>{
    const body=JSON.stringify(q);
    if(Buffer.byteLength(body)>LIMIT)return reject(Error('Bounded request only'));
    const req=httpRequest({host:'127.0.0.1',port,path,method:'POST',agent:false,
      headers:{'Content-Type':'application/json','Content-Length':Buffer.byteLength(body)}},res=>{
      let n=0;const chunks=[];res.on('data',c=>{n+=c.length;if(n>LIMIT){req.destroy(Error('Oversize response'));return}chunks.push(c)});
      res.on('end',()=>{try{const x=JSON.parse(Buffer.concat(chunks).toString('utf8'));
        if(res.statusCode===200){
          const {summaryHash,replayed,...base}=x;
          if(base.version!==VERSION||base.speaker!=='site-dojo-controller'||base.audience!=='bound-synthetic-loopback-only'||
             base.siteId!==q.siteId||base.requestId!==q.requestId||base.sourceRevision!==q.sourceRevision||
             base.execution!=='none'||base.productionAuthorized!==false||base.proofVerified!==false||
             !digest(summaryHash)||summaryHash!==hash(base)||typeof replayed!=='boolean')throw Error('Summary invalid');
        } else if(!exact(x,['version','status','reason','execution','productionAuthorized'])||x.version!==VERSION||
                  x.status!=='blocked'||x.execution!=='none'||x.productionAuthorized!==false)throw Error('Deny invalid');
        resolve({httpStatus:res.statusCode,body:x})
      }catch(e){reject(e)}});
      res.on('error',reject);
    });
    req.setTimeout(5000,()=>req.destroy(Error('Loopback timeout')));req.on('error',reject);req.end(body);
  });
  return Object.freeze({status:q=>call('/v1/status',q),readiness:q=>call('/v1/readiness',q)});
}
