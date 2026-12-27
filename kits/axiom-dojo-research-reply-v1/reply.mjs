// Offline source-only Dojo response candidate. No transcript storage, I/O, tools, model, or speech system.
import {createHash} from 'node:crypto';
export const VERSION='axiom.dojo.research.reply.v1';
export const SNAPSHOT_HASH='d338589d1f9dc826fc24d66cc8d148e37348a84bfa9f9d1381e99bd23c4bb315';
const canonical=x=>JSON.stringify(x,(_,v)=>v&&typeof v==='object'&&!Array.isArray(v)?Object.fromEntries(Object.keys(v).sort().map(k=>[k,v[k]])):v);
const digest=x=>createHash('sha256').update(canonical(x)).digest('hex');
const exact=(x,keys)=>x&&typeof x==='object'&&!Array.isArray(x)&&Object.keys(x).length===keys.length&&keys.every(k=>Object.hasOwn(x,k));
// A tiny explicit phrase-to-intent table, not a general natural-language interpreter.
const intents=[
 ['greeting',/^(hi|hey|hello|hello dojo|hey dojo|hi dojo|are you there|dojo)$/],
 ['help',/^(help|what can you do|what do you know|what can dojo do)$/],
 ['research-status',/^(how is yang mills going|how's yang mills going|how are we doing on yang mills|how is the yang mills research going|yang mills status|status of yang mills|what is the status of yang mills|yang mills progress|what has been proved in yang mills)$/],
 ['next-step',/^(what is next for yang mills|what's next for yang mills|what is the next step for yang mills|what comes next in yang mills|yang mills next step|what are the remaining yang mills steps)$/],
 ['mass-gap',/^(did we solve the mass gap|is the mass gap solved|have we solved yang mills|did we solve yang mills|did we prove the yang mills mass gap|is yang mills solved|have we proved the mass gap)$/],
 ['audit',/^(yang mills lean audit|what did lean verify in yang mills|how many theorems did lean audit|what is the yang mills proof audit)$/],
 ['clarify',/^(status|progress|what next|what is next|how is it going|how are we doing|what did we prove)$/]
];
function interpret(text){
 if(typeof text!=='string'||text.length<1||text.length>160||!/^[\x20-\x7e\u2010-\u2015]+$/.test(text))return 'invalid';
 const t=text.toLowerCase().trim().replace(/[-\u2010-\u2015]/g,' ').replace(/[?.!]+$/,'').trim().replace(/\s+/g,' ');
 const found=intents.filter(([,p])=>p.test(t));return found.length===1?found[0][0]:'unsupported';
}
export function createResearchDojo(snapshotText){
 if(typeof snapshotText!=='string'||snapshotText.length>32768)throw Error('Snapshot unavailable');
 let s;try{s=JSON.parse(snapshotText)}catch{throw Error('Snapshot unavailable')}
 if(digest(s)!==SNAPSHOT_HASH)throw Error('Snapshot failed exact pin');
 const refs=[s.root,s.graph,s.audit].map(x=>({commit:s.sourceCommit,path:x.path,gitBlob:x.gitBlob,url:'https://github.com/wwwourstudio/Axiom/blob/'+s.sourceCommit+'/'+x.path}));
 const n=id=>s.nodes.find(x=>x.id===id);
 if(s.audit.exit!==0||s.audit.warnings!==0||s.audit.errors!==0||s.audit.sorryAx!==0||s.canonicalPrefix.boundIDs.join(',')!=='1,2'||
 n('FIN-C01').status!=='native_verified'||n('FIN-C02').status!=='native_verified'||n('FIN-C03.RP02a').status!=='native_verified'||
 s.nextReady!=='FIN-C03.RP02b'||n(s.nextReady).status!=='open_native_analytic_candidate'||s.actualPhysicalProofsClosed!==0||s.physicalGap!=='unproved')throw Error('Snapshot inconsistency');
 // No request text, input metadata, history, raw notes, or request form is copied to output.
 function response(intent,status,answer,reference=false){
  return {version:VERSION,speaker:'Dojo',intent,status,caption:answer,speech:answer,sourceCommit:reference?s.sourceCommit:null,
   references:reference?refs.map(x=>({...x})):[],execution:'none',productionAuthorized:false};
 }
 return Object.freeze({
  respond(input){
   if(!exact(input,['version','text','sourceCommit'])||input.version!==VERSION)return response('invalid','refused','I could not accept that request. Ask a short research question.');
   if(input.sourceCommit!==null&&input.sourceCommit!==s.sourceCommit)return response('stale','refused','That research snapshot is not available here. An independently checked update is needed.');
   const intent=interpret(input.text);
   switch(intent){
    case 'greeting':return response(intent,'answered','I’m Dojo. I can report the verified Yang–Mills research status or the next open proof step.');
    case 'help':return response(intent,'answered','I can explain the verified Yang–Mills progress, the next proof obligation, or the latest Lean audit. I cannot run proofs or control the computer in this prototype.');
    case 'research-status':return response(intent,'answered','The finite SU(2) Wilson probability law and its gauge invariance are now verified in Lean. The canonical proof prefix contains two of the 52 required interfaces, and the time and raw-link reflection geometry also passed. The native archive audit covered '+s.audit.theoremAuditCount+' theorems with zero errors, warnings or sorry axioms. Reflection positivity, the physical mass gap, and continuum existence remain unproved.',true);
    case 'next-step':return response(intent,'answered','The next ready proof obligation is '+s.nextReady+': construct the reflected gauge-valued link configuration, invert the temporal links, prove the reflection is involutive, and check the signed holonomy transformation. The following plaquette action and invariant-measure steps remain open. This is not yet reflection positivity.',true);
    case 'mass-gap':return response(intent,'answered','No. The actual finite SU(2) normalization and gauge invariance are verified, along with preparatory reflection geometry. The positive physical mass gap and continuum Yang–Mills existence remain unproved.',true);
    case 'audit':return response(intent,'answered','The pinned native Lean audit exited successfully and reports '+s.audit.theoremAuditCount+' archive theorems checked, zero errors, zero warnings, and no sorry axioms. The new fixed canonical finite SU(2) prefix binds only C01 and C02. C03 through C52 remain unbound; the count is not a mass-gap proof.',true);
    case 'clarify':return response(intent,'clarification','Do you mean the Yang–Mills research progress, the next open proof step, or the Lean verification audit?');
    case 'invalid':return response(intent,'refused','I could not accept that request. Ask a short research question.');
    default:return response(intent,'unsupported','I do not have a verified answer for that request. I can report the Yang–Mills research status, next step, or Lean audit.');
   }
  }
 });
}
