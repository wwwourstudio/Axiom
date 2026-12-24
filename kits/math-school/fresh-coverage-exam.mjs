// Axiom fresh family-disjoint follow-up exam; frozen before outcomes. Author: Uncle Ted.
// Fixed statements and tactics, no arbitrary file/code execution; no simulated outcomes.
import {spawn} from 'node:child_process';
import {execFileSync} from 'node:child_process';
import {mkdtempSync,writeFileSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
const pin='97c12b4b3a30da846df0acb6ea9bedffa21428ea';
export const taskBank=Object.freeze([
  [
    "prod-affine-order",
    "Prod",
    "test",
    "∀ p q : Nat × Nat, p.1 ≤ q.1 → 4 * p.1 + 2 ≤ 4 * q.1 + 6"
  ],
  [
    "prod-linear-injective",
    "Prod",
    "test",
    "∀ p q : Int × Int, 5 * p.2 + 1 = 5 * q.2 + 1 → p.2 = q.2"
  ],
  [
    "prod-swap-twice",
    "Prod",
    "test",
    "∀ p : Nat × Bool, p.swap.swap = p"
  ],
  [
    "prod-closed",
    "Prod",
    "test",
    "((3, true) : Nat × Bool).1 = 3"
  ],
  [
    "sum-inl-injective",
    "Sum",
    "test",
    "∀ a b : Nat, (Sum.inl a : Sum Nat Bool) = Sum.inl b → a = b"
  ],
  [
    "sum-inr-injective",
    "Sum",
    "test",
    "∀ a b : Bool, (Sum.inr a : Sum Nat Bool) = Sum.inr b → a = b"
  ],
  [
    "sum-distinct",
    "Sum",
    "test",
    "∀ a : Nat, ∀ b : Bool, (Sum.inl a : Sum Nat Bool) ≠ Sum.inr b"
  ],
  [
    "sum-closed",
    "Sum",
    "test",
    "(Sum.inr true : Sum Nat Bool) = Sum.inr true"
  ],
  [
    "string-length-affine",
    "String",
    "test",
    "∀ s t : String, s.length ≤ t.length → 5 * s.length + 2 ≤ 5 * t.length + 9"
  ],
  [
    "string-length-injective",
    "String",
    "test",
    "∀ s t : String, 2 * s.length + 3 = 2 * t.length + 3 → s.length = t.length"
  ],
  [
    "string-length-offset",
    "String",
    "test",
    "∀ s : String, s.length + 9 - 2 = s.length + 7"
  ],
  [
    "string-closed",
    "String",
    "test",
    "\"abc\".length = 3"
  ]
].map(([id,family,split,statement])=>Object.freeze({id,family,split,statement})));
export const actions=Object.freeze(['rfl','simp','intros; omega','decide','simp_all; omega']);
const allowed=new Set(['propext','Classical.choice','Quot.sound']);
const sha=s=>createHash('sha256').update(s).digest('hex');
const toolEnv=dir=>({PATH:process.env.PATH||'/usr/bin:/bin',HOME:dir,LANG:'C.UTF-8'});
function audit(out){
 const lines=out.split(/\r?\n/).map(x=>x.trim()).filter(x=>/^'axiom_coverage_task' (depends on axioms:|does not depend on any axioms)/.test(x));
 if(lines.length!==1)return null;
 if(lines[0]==="'axiom_coverage_task' does not depend on any axioms")return [];
 const m=lines[0].match(/^'axiom_coverage_task' depends on axioms: \[([^\]]*)\]$/);if(!m)return null;
 const ax=m[1].split(',').map(x=>x.trim()).filter(Boolean);return ax.every(x=>allowed.has(x))?ax:null;
}
async function verify(task,tactic,lean,version){
 const dir=mkdtempSync(join(tmpdir(),'axiom-coverage-'));
 const source='set_option maxHeartbeats 200000\nset_option warningAsError true\ntheorem axiom_coverage_task : '+task.statement+' := by\n  '+tactic+'\n#print axioms axiom_coverage_task\n';
 const file=join(dir,'Task.lean');writeFileSync(file,source,{mode:0o600});
 const before=performance.now();
 try{
   const result=await new Promise(resolve=>{
     const p=spawn(lean,['--threads=1','--memory=1024',file],{cwd:dir,env:toolEnv(dir)});
     let out='',timeout=false,overflow=false;
     const add=d=>{out+=String(d);if(out.length>262144){overflow=true;p.kill('SIGKILL');}};
     p.stdout.on('data',add);p.stderr.on('data',add);
     const timer=setTimeout(()=>{timeout=true;p.kill('SIGKILL');},10000);
     p.on('error',()=>{clearTimeout(timer);resolve({status:null,out,unavailable:true});});
     p.on('close',status=>{clearTimeout(timer);resolve({status,out,unavailable:timeout||overflow});});
   });
   const resourceFailure=result.unavailable||/excessive memory consumption|maximum heartbeat|maximum recursion depth|out of memory/i.test(result.out);
   const axioms=audit(result.out),verified=result.status===0&&!resourceFailure&&axioms!==null;
   return {...task,tactic,status:verified?'verified':resourceFailure?'unavailable':'rejected',axioms:verified?axioms:null,statementHash:sha(task.statement),sourceHash:sha(source),ms:Math.round(performance.now()-before),diagnostic:result.out.replaceAll(file,'Task.lean').trim().slice(0,300)};
 }finally{rmSync(dir,{recursive:true,force:true});}
}
export async function runExam({lean='lean',only}={}){
 const version=execFileSync(lean,['--version'],{encoding:'utf8',timeout:5000}).trim();
 if(!version.includes('4.37.0-rc2')||!version.includes(pin))throw Error('Pinned Lean version unavailable');
 const tasks=only?taskBank.filter(t=>t.id===only):taskBank;if(!tasks.length)throw Error('Unknown task');
 const all=tasks.flatMap(t=>actions.map(a=>[t,a])),rows=Array(all.length);let next=0;
 await Promise.all(Array.from({length:2},async()=>{while(next<all.length){const n=next++,[t,a]=all[n];rows[n]=await verify(t,a,lean,version);}}));
 const summary=Object.fromEntries(['train','dev','test'].map(split=>{
  const sub=rows.filter(x=>x.split===split),ids=[...new Set(sub.map(x=>x.id))];
  return [split,{tasks:ids.length,attempts:sub.length,verified:sub.filter(x=>x.status==='verified').length,solved:ids.filter(id=>sub.some(x=>x.id===id&&x.status==='verified')).length,simp:sub.filter(x=>x.tactic==='simp'&&x.status==='verified').length,unavailable:sub.filter(x=>x.status==='unavailable').length}];
 }));
 return {version,summary,rows};
}
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){try{const x=await runExam({lean:process.env.AXIOM_LEAN_BIN||'lean',only:process.argv[2]});console.log(JSON.stringify(x,null,2));if(x.rows.some(r=>r.status==='unavailable'))process.exitCode=2;}catch(e){console.error(String(e.message||e));process.exitCode=2;}}
