// Axiom math-school v0.1 — actual bounded Lean proof assistance. Author: Uncle Ted.
// Only trusted built-in educational tasks and fixed allowed tactics, no arbitrary source/command input.
import {spawnSync} from 'node:child_process';
import {mkdtempSync,writeFileSync,rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
const PIN='4.37.0-rc2',REV='97c12b4b3a30da846df0acb6ea9bedffa21428ea';
const tasks=Object.freeze([
 ['nat-add-zero','Nat','∀ n : Nat, n + 0 = n'],
 ['nat-zero-add','Nat','∀ n : Nat, 0 + n = n'],
 ['nat-order','Nat','∀ n m : Nat, n ≤ m → n + 2 ≤ m + 2'],
 ['nat-succ-injective','Nat','∀ n m : Nat, n + 1 = m + 1 → n = m'],
 ['nat-concrete','Nat','(12 : Nat) + 31 = 43'],
 ['int-zero','Int','∀ n : Int, n + 0 = n'],
 ['int-cancel','Int','∀ n m : Int, n + 7 = m + 7 → n = m'],
 ['int-order','Int','∀ n m : Int, n < m → n - 1 < m - 1'],
 ['int-concrete','Int','(-12 : Int) + 19 = 7'],
 ['bool-not-not','Bool','∀ b : Bool, !(!b) = b'],
 ['bool-true-v2','Bool','∀ b : Bool, (b && true) = b'],
 ['bool-false-v2','Bool','∀ b : Bool, (b || false) = b'],
 ['list-nil','List','∀ xs : List Nat, xs ++ [] = xs'],
 ['list-length','List','∀ x : Nat, ([x] : List Nat).length = 1'],
 ['list-map-id','List','∀ xs : List Nat, xs.map id = xs'],
 ['list-reverse','List','∀ xs : List Nat, xs.reverse.reverse = xs'],
 ['option-some','Option','∀ x : Nat, (some x : Option Nat).isSome = true'],
 ['option-none','Option','(none : Option Nat).isSome = false'],
 ['option-map','Option','∀ x : Nat, (some x : Option Nat).map id = some x'],
 ['option-concrete','Option','(some 3 : Option Nat).getD 2 = 3']
].map(([id,family,statement])=>Object.freeze({id,family,statement,split:['List','Option'].includes(family)?'test':'train'})));
const tactics=Object.freeze(['rfl','simp','intros; omega','decide']);
const allowed=new Set(['propext','Classical.choice','Quot.sound']);
const digest=s=>createHash('sha256').update(s).digest('hex');
function launch(exe,args,cwd,timeout=12000){return spawnSync(exe,args,{cwd,encoding:'utf8',timeout,maxBuffer:256*1024,env:{PATH:process.env.PATH||'/usr/bin:/bin',HOME:cwd,LANG:'C.UTF-8'}});}
function compiler(lean,dir){
 const r=launch(lean,['--version'],dir,5000),output=(r.stdout||'').trim();
 if(r.status!==0||!output.includes(PIN)||!output.includes(REV))throw Error('Pinned native Lean '+PIN+' compiler unavailable; no proof result.');
 return output;
}
function axiomAudit(output){
 const rows=output.split(/\r?\n/).map(s=>s.trim()).filter(s=>/^'axiom_task' (depends on axioms:|does not depend on any axioms)/.test(s));
 if(rows.length!==1)return null;
 if(rows[0]==="'axiom_task' does not depend on any axioms")return [];
 const m=rows[0].match(/^'axiom_task' depends on axioms: \[([^\]]*)\]$/);
 if(!m)return null;
 const a=m[1].split(',').map(x=>x.trim()).filter(Boolean);
 return a.every(x=>allowed.has(x))?a:null;
}
function attempt(task,tactic,lean,dir,version){
 const source='import Lean\nset_option maxHeartbeats 100000\nset_option warningAsError true\ntheorem axiom_task : '+task.statement+' := by\n  '+tactic+'\n#print axioms axiom_task\n';
 const path=join(dir,'Task.lean');writeFileSync(path,source,{mode:0o600});
 const start=performance.now(),r=launch(lean,[path],dir),output=(r.stdout||'')+'\n'+(r.stderr||''),axioms=axiomAudit(output);
 return {id:task.id,family:task.family,split:task.split,statement:task.statement,tactic,status:r.status===0&&!r.error&&axioms!==null?'verified':r.error?'unavailable':'rejected',axioms:r.status===0?axioms:null,sourceHash:digest(source),statementHash:digest(task.statement),compiler:version,ms:Math.round(performance.now()-start),diagnostic:output.trim().slice(0,600)};
}
export const listTasks=()=>tasks;
export function execute({lean='lean',id,benchmark=false,order=tactics}={}){
 if(!Array.isArray(order)||order.length!==tactics.length||new Set(order).size!==tactics.length||order.some(t=>!tactics.includes(t)))throw Error('Invalid tactic order');
 const dir=mkdtempSync(join(tmpdir(),'axiom-proof-'));
 try{
  const version=compiler(lean,dir);
  const selected=benchmark&&!id?tasks:tasks.filter(t=>t.id===id);
  if(!selected.length)throw Error('Unknown task ID; use --list.');
  const attempts=[];
  for(const task of selected)for(const tactic of order){const r=attempt(task,tactic,lean,dir,version);attempts.push(r);if(!benchmark&&r.status==='verified')break;}
  return {version,taskCount:selected.length,checkedAttempts:attempts.length,verifiedAttempts:attempts.filter(x=>x.status==='verified').length,solved:new Set(attempts.filter(x=>x.status==='verified').map(x=>x.id)).size,attempts};
 }finally{rmSync(dir,{recursive:true,force:true});}
}
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){
if(process.argv.includes('--list'))console.log(JSON.stringify(tasks,null,2));
else if(process.argv.includes('--bench')||process.argv.includes('--task')){
 try{const i=process.argv.indexOf('--task');const r=execute({id:i>=0?process.argv[i+1]:undefined,benchmark:process.argv.includes('--bench'),lean:process.env.AXIOM_LEAN_BIN||'lean'});console.log(JSON.stringify(r,null,2));if(!r.solved)process.exitCode=1;}
 catch(e){console.error(String(e.message||e));process.exitCode=2;}
}

}
