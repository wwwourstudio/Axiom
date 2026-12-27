// Offline composition of pinned site registry and evidence planner. Not production auth.
import {readFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
const pins={
 '../axiom-site-dojo-runtime-v1/registry.mjs':'6a545fc97c48ec0ff45cd92cb0d497504c3d2d5d',
 '../axiom-site-v1/contract.mjs':'6e659b54f05b3a14321274c1fd4c9c292a6c550a',
 '../../integrations/website-orchestration-v1/evidence-frontier.mjs':'67051edd3748fbe1fc14f15ca339de0d79cfa78c',
 '../../integrations/website-orchestration-v1/plan.mjs':'8a8cc594812141a3898c90b6dbae5e2450cc3cf5'
};
for(const [path,pin] of Object.entries(pins)){
 const bytes=readFileSync(new URL(path,import.meta.url));
 if(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex')!==pin)throw Error('Pinned dependency changed');
}
const {OfflineRegistry,sampleManifests}=await import(new URL('../axiom-site-dojo-runtime-v1/registry.mjs',import.meta.url));
const {createEvidencePlanner}=await import(new URL('../../integrations/website-orchestration-v1/evidence-frontier.mjs',import.meta.url));
export const VERSION='axiom.matrix-hierarchy.offline.v1';
const hash=x=>createHash('sha256').update(JSON.stringify(x)).digest('hex');
const canonical=x=>JSON.stringify(x,(_,v)=>v&&typeof v==='object'&&!Array.isArray(v)?Object.fromEntries(Object.keys(v).sort().map(k=>[k,v[k]])):v);
const exact=(x,keys)=>x&&typeof x==='object'&&!Array.isArray(x)&&Object.keys(x).length===keys.length&&keys.every(k=>Object.hasOwn(x,k));
const requestKeys=['version','requestId','siteId','sourceRevision','page','component','capability','kind','inputs','evidence'];
const clone=x=>JSON.parse(JSON.stringify(x));
export const topology=Object.freeze({
 matrix:Object.freeze({id:'axiom-matrix-v1',name:'Axiom',role:'Matrix',parentId:null,speaksToClient:false}),
 originalDojo:Object.freeze({id:'axiom-original-dojo-v1',name:'Dojo',role:'predictor-and-controller',formerName:'JEPA',parentId:'axiom-matrix-v1',speaksToClient:false}),
 originalNeo:Object.freeze({id:'axiom-original-neo-v1',name:'Neo',role:'worker-template',parentId:'axiom-original-dojo-v1',speaksToClient:false,notesTo:'axiom-original-dojo-v1'})
});
function branch(s){
 const dojo={id:s.dojoId,name:'Dojo',role:'site-predictor-and-controller',parentId:topology.matrix.id,instanceOf:topology.originalDojo.id,siteId:s.siteId,speaksToClient:true};
 const neo={id:hash([VERSION,dojo.id,'Neo']),name:'Neo',role:'site-worker-template',parentId:dojo.id,instanceOf:topology.originalNeo.id,speaksToClient:false,notesTo:dojo.id};
 return {dojo,neo};
}
const deny=()=>({version:VERSION,status:'blocked',execution:'none',productionAuthorized:false});
function summary(s,kind,payload){
 const {dojo}=branch(s);
 const base={version:VERSION,kind,speaker:'Dojo',speakerId:dojo.id,siteId:s.siteId,status:payload.status,
   execution:'none',proofVerified:false,productionAuthorized:false,payload};
 return {...base,summaryHash:hash(base)};
}
// Trusted local operator constructs and approves. It receives a distinct scoped
// site facade; raw registry/Neo tasks never leave the Matrix object.
export class OfflineMatrix {
 #registry;#planner;#sites=new WeakMap();
 constructor({statePath,coreDir,pythonPath,readReceipt=()=>null,findPremise=()=>null}){
  this.#registry=new OfflineRegistry({statePath,coreDir,pythonPath});
  this.#planner=createEvidencePlanner({registry:this.#registry,readReceipt,findPremise});
 }
 approveSite(ownerId,manifest){
  if(!Object.values(sampleManifests()).some(m=>canonical(m)===canonical(manifest)))return deny();
  const r=this.#registry.approveSite(ownerId,JSON.stringify(manifest));
  if(r.status!=='approved')return deny();
  return {status:'approved',dojoId:r.dojoId,replayed:r.replayed};
 }
 openSite(siteId,ownerId){
  const session=this.#registry.openLocalSession(siteId,ownerId);
  if(!session)return null;
  const s=this.#registry.snapshot(session),t=Object.freeze(Object.create(null));
  this.#sites.set(t,session);
  // Site receives only a status facade. No shared/parent/worker access or graph ingress.
  return Object.freeze({hostToken:t,site:Object.freeze({status:q=>this.#status(t,q)})});
 }
 #scope(token){
  const session=this.#sites.get(token);
  const s=session&&this.#registry.snapshot(session);
  return s?{session,s}:null;
 }
 #status(token,q){
  const b=this.#scope(token);
  if(!b||!exact(q,requestKeys)||q.kind!=='status'||q.siteId!==b.s.siteId)return deny();
  const r=this.#registry.dispatch(b.session,JSON.stringify(q));
  if(!r.contract?.receipt||r.instance!==null||r.receipt!==null||r.result!==null||r.status==='blocked')return deny();
  return summary(b.s,'status',{status:r.status,reason:r.reason,sourceRevision:q.sourceRevision,requestId:q.requestId,replayed:r.replayed});
 }
 // Operator audit: shows only the actual durable worker task identity and parentage,
 // not worker response, note content, raw receipt or client-facing prediction.
 inspect(token){
  const b=this.#scope(token);if(!b)return null;
  const {dojo,neo}=branch(b.s);
  return clone({matrix:topology.matrix,originalDojo:topology.originalDojo,originalNeo:topology.originalNeo,
   dojo,neo,siteId:b.s.siteId,requestCount:b.s.requestCount,proposalCount:b.s.proposalCount,
   tasks:b.s.instances.map(i=>({id:i.instance_id,parentId:neo.id,siteId:b.s.siteId,notesTo:dojo.id,ephemeral:true,outcome:i.outcome})),
   productionAuthorized:false});
 }
 // Local operator only. Caller-supplied catalog cannot be inserted via site facade.
 // The existing independent evidence planner is authoritative, and the projection
 // strips raw worker note identifiers/producer content before Dojo speaks.
 summarizeCheckedNotes(token,graph,noteIds){
  const b=this.#scope(token);if(!b)return deny();
  const r=this.#planner.summarize(b.session,graph,noteIds);
  if(r.status!=='summary'||r.speaker!=='site-dojo-controller'||r.execution!=='none'||r.productionAuthorized!==false)return deny();
  return summary(b.s,'checked-notes',{status:'summary',method:'deterministic-receipt-summary',
    checked:r.checked.map(x=>({fact:x.fact,valueDigest:x.valueDigest,sources:x.sources.map(y=>({sourceDigest:y.sourceDigest,claimReceipt:y.claimReceipt}))})),
    heldCount:r.held.length,missing:r.missing.map(x=>({nodeId:x.nodeId,premise:x.premise}))});
 }
 // Only the operator can ask the existing registry for the pinned fixture proposal.
 // Output stays an internal receipt-bound note disposition, not raw tactic or proof.
 runApprovedFixture(token,q){
  const b=this.#scope(token);if(!b||!exact(q,requestKeys)||q.kind!=='proposal'||q.siteId!==sampleManifests().axiom.siteId||q.siteId!==b.s.siteId)return deny();
  const r=this.#registry.dispatch(b.session,JSON.stringify(q));
  if(!r.contract?.receipt||r.status==='blocked')return deny();
  if(r.instance&&(!r.receipt||!this.#registry.validateReceipt(b.session,JSON.stringify(q),JSON.stringify(r.receipt))))return deny();
  return {version:VERSION,status:r.status,noteStatus:r.instance?'receipt-bound-internal-only':'no-worker-started',
   recipientDojoId:b.s.dojoId,proofVerified:false,productionAuthorized:false};
 }
 close(){this.#sites=new WeakMap();this.#registry.close()}
}
