// Axiom actual harder exact-statement math curriculum. Author: Uncle Ted.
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
 ['nat-affine-order','Nat','train','∀ n m : Nat, n ≤ m → 3 * n + 1 ≤ 3 * m + 5'],
 ['nat-affine-injective','Nat','train','∀ n m : Nat, 2 * n + 1 = 2 * m + 1 → n = m'],
 ['nat-sub-offset','Nat','train','∀ n : Nat, n + 7 - 3 = n + 4'],
 ['nat-parity-bound','Nat','train','∀ n : Nat, n % 2 ≤ 1'],
 ['int-affine','Int','train','∀ n m : Int, n < m → 4 * n + 2 < 4 * m + 3'],
 ['int-translate','Int','train','∀ n m : Int, n - m = 4 → n = m + 4'],
 ['int-neg-bound','Int','train','∀ n : Int, n ≥ 9 → -n ≤ -9'],
 ['int-affine-injective','Int','train','∀ n m : Int, 3 * n - 2 = 3 * m - 2 → n = m'],
 ['bool-and-comm','Bool','train','∀ a b : Bool, (a && b) = (b && a)'],
 ['bool-or-comm','Bool','train','∀ a b : Bool, (a || b) = (b || a)'],
 ['bool-distrib','Bool','train','∀ a b c : Bool, (a && (b || c)) = ((a && b) || (a && c))'],
 ['bool-concrete','Bool','train','(true && (false || true)) = true'],
 ['list-affine-length','List','dev','∀ a b : List Nat, a.length ≤ b.length → 2 * a.length + 1 ≤ 2 * b.length + 3'],
 ['list-length-injective','List','dev','∀ a b : List Nat, 3 * a.length + 7 = 3 * b.length + 7 → a.length = b.length'],
 ['list-sub-length','List','dev','∀ a : List Nat, a.length + 5 - 2 = a.length + 3'],
 ['list-concrete','List','dev','([1,2,3] : List Nat).length = 3'],
 ['option-getd-order','Option','test','∀ a b : Nat, a ≤ b → 2 * ((some a : Option Nat).getD 0) + 1 ≤ 2 * ((some b : Option Nat).getD 0) + 3'],
 ['option-getd-injective','Option','test','∀ a b : Nat, 3 * ((some a : Option Nat).getD 0) + 4 = 3 * ((some b : Option Nat).getD 0) + 4 → a = b'],
 ['option-closed','Option','test','(some 7 : Option Nat).getD 2 = 7'],
 ['array-size-affine','Array','test','∀ a b : Array Nat, a.size ≤ b.size → 2 * a.size + 1 ≤ 2 * b.size + 3'],
 ['array-size-injective','Array','test','∀ a b : Array Nat, 3 * a.size + 1 = 3 * b.size + 1 → a.size = b.size'],
 ['array-closed','Array','test','(#[1,2,3] : Array Nat).size = 3'],
 ['fin-bound','Fin','test','∀ a : Fin 8, 2 * a.val + 1 ≤ 15'],
 ['fin-affine-injective','Fin','test','∀ a b : Fin 8, 2 * a.val + 1 = 2 * b.val + 1 → a.val = b.val']
].map(([id,family,split,statement])=>Object.freeze({id,family,split,statement})));
export const actions=Object.freeze(['rfl','simp','intros; omega','decide','simp_all; omega']);
const allowed=new Set(['propext','Classical.choice','Quot.sound']);
const sha=s=>createHash('sha256').update(s).digest('hex');
const toolEnv=dir=>({PATH:process.env.PATH||'/usr/bin:/bin',HOME:dir,LANG:'C.UTF-8'});
function audit(out){
 const lines=out.split(/\r?\n/).map(x=>x.trim()).filter(x=>/^'axiom_hard_task' (depends on axioms:|does not depend on any axioms)/.test(x));
 if(lines.length!==1)return null;
 if(lines[0]==="'axiom_hard_task' does not depend on any axioms")return [];
 const m=lines[0].match(/^'axiom_hard_task' depends on axioms: \[([^\]]*)\]$/);if(!m)return null;
 const ax=m[1].split(',').map(x=>x.trim()).filter(Boolean);return ax.every(x=>allowed.has(x))?ax:null;
}
async function verify(task,tactic,lean,version){
 const dir=mkdtempSync(join(tmpdir(),'axiom-hard-'));
 const source='set_option maxHeartbeats 200000\nset_option warningAsError true\ntheorem axiom_hard_task : '+task.statement+' := by\n  '+tactic+'\n#print axioms axiom_hard_task\n';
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
