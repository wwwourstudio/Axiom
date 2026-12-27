// Synthetic operator-owned local static art fixture. No network, production auth, model, or site execution.
import {readFileSync} from 'node:fs';
import {join} from 'node:path';
import {pathToFileURL} from 'node:url';
import {createHash,randomUUID} from 'node:crypto';
import {OfflineMatrix} from '../axiom-matrix-hierarchy-v1/matrix.mjs';
import {sampleManifests} from '../axiom-site-dojo-runtime-v1/registry.mjs';
import {claimBinding} from '../../integrations/website-orchestration-v1/evidence-frontier.mjs';
export const OWNER='synthetic-gather-owner';
export const GATHER_KIT_COMMIT='f698c8ad03b357dc26a59752eaf54a4bc386eb12';
const PINS={'overlay-prototype.mjs':'123a521174e59449d58614b724ba149ae9ad83ab','kit-interview.mjs':'2a0496556197932ac829a7c9fc91762fd9c58e32','qualification.json':'2e7c86bd92672b8e06b8f7ee7fdc8b0a69c81ca9'};
const sha=x=>createHash('sha256').update(x).digest('hex');
const hash=x=>sha(JSON.stringify(x));
const canonical=x=>JSON.stringify(x,(_,v)=>v&&typeof v==='object'&&!Array.isArray(v)?Object.fromEntries(Object.keys(v).sort().map(k=>[k,v[k]])):v);
const exact=(x,ks)=>x&&typeof x==='object'&&!Array.isArray(x)&&Object.keys(x).length===ks.length&&ks.every(k=>Object.hasOwn(x,k));
const deny=reason=>({status:'blocked',reason,syntheticOnly:true,productionAuthorized:false});
const allowed=['overlay','backdrop'];
const manifest=sampleManifests().gather;
const fixtureRevision=sha('original-synthetic-gather-brand-fixtures-v1');
const fixtureRequest='field-notes-1280x720';
const manifestDigest=sha(canonical(manifest));
function source(path,p){
 const bytes=readFileSync(join(path,p));
 if(createHash('sha1').update('blob '+bytes.length+'\0').update(bytes).digest('hex')!==PINS[p])throw Error('Reviewed Gather source mismatch: '+p);
 return bytes;
}
export async function createGatherStaticFixture({gatherRoot,statePath,coreDir,pythonPath,approved=false,ownerId=OWNER,siteId=manifest.siteId}){
 if(approved!==true||ownerId!==OWNER||siteId!==manifest.siteId)return deny('no-approved-synthetic-binding');
 const kitPath=join(gatherRoot,'evidence','gather-dojo-static-kit-v1');
 for(const p of Object.keys(PINS))source(kitPath,p);
 const {nextQuestion,previewKit,approveKit}=await import(pathToFileURL(join(kitPath,'kit-interview.mjs')).href);
 const archive=JSON.parse(source(kitPath,'qualification.json'));
 const row=archive.rows.find(r=>r.id===fixtureRequest);
 if(!row||archive.productionAuthorized!==false||archive.execution!=='none'||archive.modelEligibleForRelease!==false)throw Error('Reviewed archive missing');
 const brief={layout:'editorial',palette:'midnight',channel:'FIELD NOTES',tone:'calm',typeface:'sans',format:'1280x720',
 webcamSafe:{x:750,y:1000,w:8500,h:6800},captionSafe:{x:750,y:7900,w:8500,h:1100},transparency:'transparent-overlay-opaque-backdrop',
 items:['overlay','backdrop','logo','alert'],alertText:'NEXT SEGMENT'};
 const q=nextQuestion(brief),kit=previewKit(brief,fixtureRequest,fixtureRevision);
 if(q.status!=='checked-brief'||kit.status!=='preview-kit'||q.briefHash!==row.briefHash||kit.briefHash!==row.briefHash||kit.approvalDigest!==row.approvalDigest||kit.assets.length!==4)throw Error('Exact reviewed kit mismatch');
 // Independent check against immutable reviewed archive, not a new raster audit.
 for(const a of kit.assets){const r=row.raster.find(x=>x.kind===a.kind);if(!r||a.assetHash!==sha(a.svg)||a.assetHash!==r.svgSha256||a.width!==r.width||a.height!==r.height)throw Error('Reviewed artifact mismatch')}
 for(const p of Object.keys(PINS))source(kitPath,p);
 const receipts=new Map(),matrix=new OfflineMatrix({statePath,coreDir,pythonPath,readReceipt:id=>receipts.get(id)});
 try{
  const approval=matrix.approveSite(OWNER,manifest),opened=matrix.openSite(manifest.siteId,OWNER);
  if(approval.status!=='approved'||!opened){matrix.close();return deny('registry-denied')}
  const {hostToken,site}=opened,scope={siteId:manifest.siteId,principalId:OWNER,dojoId:approval.dojoId,manifestDigest};
  const nodes=allowed.map(target=>({id:target,kind:'documentation',goal:target,claim:hash([GATHER_KIT_COMMIT,fixtureRequest,target]),producer:'static-kit-renderer',deps:[],required:[],childOf:null}));
  const draft={id:'reviewed-static-kit',revision:0,nodes,premises:[],checks:[],failures:[]};
  const graph={...draft,checks:nodes.map(n=>n.id+'-claim')};
  for(const n of nodes){
   const a=kit.assets.find(x=>x.kind===n.id),artifact=row.raster.find(x=>x.kind===n.id).svgSha256;
   const fields={...scope,graphId:draft.id,checker:'pinned-archive-checker',artifact};
   receipts.set(n.id+'-claim',{...fields,id:n.id+'-claim',type:'claim',node:n.id,binding:claimBinding(scope,draft,n,[],[]),outcome:'verified'});
   receipts.set(n.id+'-note',{...fields,id:n.id+'-note',type:'worker-note',node:n.id,producer:n.producer,claimReceipt:n.id+'-claim',fact:n.id,value:a.assetHash,outcome:'verified'});
  }
  let active=true,current=null,count=0;
  const nonce=randomUUID();
  const c=manifest.components[0],cap=c.capabilities[0];
  function scopeStatus(){
   const r=site.status({version:manifest.version,siteId:manifest.siteId,sourceRevision:manifest.sourceRevision,requestId:'static:'+nonce+':'+(++count),page:c.page,component:c.component,capability:cap.id,kind:'status',inputs:{},evidence:[]});
   return r.status==='unavailable'&&r.speaker==='Dojo'&&r.speakerId===approval.dojoId&&r.productionAuthorized===false;
  }
  const summary=target=>{
   const r=matrix.summarizeCheckedNotes(hostToken,graph,[target+'-note']);
   const {summaryHash,...base}=r;
   if(r.status!=='summary'||r.speaker!=='Dojo'||r.speakerId!==approval.dojoId||r.productionAuthorized!==false||r.payload.checked.length!==1||r.payload.checked[0].fact!==target||r.payload.checked[0].valueDigest!==kit.assets.find(x=>x.kind===target).assetHash||summaryHash!==hash(base))return null;
   return summaryHash;
  };
  function payload(status,target,previewId,approvalDigest,checkedSummaryHash){
   const a=kit.assets.find(x=>x.kind===target);
   return {status,speaker:'Dojo',speakerId:approval.dojoId,siteId:manifest.siteId,syntheticOnly:true,productionAuthorized:false,
    target,previewId,approvalDigest,svg:a.svg,assetHash:a.assetHash,width:a.width,height:a.height,checkedSummaryHash};
  }
  const facade=Object.freeze({
   preview(input){
    if(!active||!exact(input,['target'])||!allowed.includes(input.target))return deny('unsupported-preview');
    current=null;
    if(!scopeStatus())return deny('unavailable-binding');
    const target=input.target,checkedSummaryHash=summary(target);if(!checkedSummaryHash)return deny('unverified-artifact');
    const previewId=hash([nonce,count,target,approval.dojoId]);
    const approvalDigest=hash([GATHER_KIT_COMMIT,fixtureRevision,manifestDigest,scope.principalId,approval.dojoId,target,previewId,kit.approvalDigest,kit.assets.find(a=>a.kind===target).assetHash]);
    current={target,previewId,approvalDigest,checkedSummaryHash};
    return payload('preview',target,previewId,approvalDigest,checkedSummaryHash);
   },
   approve(input){
    if(!active||!exact(input,['target','previewId','approvalDigest','approved'])||input.approved!==true||!current||
     ['target','previewId','approvalDigest'].some(k=>input[k]!==current[k]))return deny('stale-or-missing-explicit-approval');
    if(!scopeStatus()||summary(input.target)!==current.checkedSummaryHash)return deny('binding-changed');
    const r=approveKit(brief,fixtureRequest,fixtureRevision,{approved:true,approvalDigest:kit.approvalDigest});
    if(r.status!=='approved-local-kit'||r.productionAuthorized!==false||!r.assetHashes.some(x=>x.kind===input.target&&x.hash===kit.assets.find(a=>a.kind===input.target).assetHash))return deny('reviewed-kit-approval-rejected');
    const out=payload('approved-local-candidate',current.target,current.previewId,current.approvalDigest,current.checkedSummaryHash);
    current=null;return out;
   }
  });
  return Object.freeze({status:'started',site:facade,close(){if(active){active=false;current=null;matrix.close()}}});
 }catch(e){matrix.close();throw e}
}
