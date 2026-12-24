// Axiom expanded audited core inventory with disjoint new family splits.
// Author: Uncle Ted. Lean library declarations remain available to the automation;
// this is tactic-selection/retrieval training, not novel theorem discovery.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {spawn,execFileSync} from 'node:child_process';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import {pathToFileURL} from 'node:url';
export const CORE_SHA='08a97d30a89da494145fcd3b4c2dd1d60fa8a81b43ea642999b4ea6a12f50cbd';
const PIN='97c12b4b3a30da846df0acb6ea9bedffa21428ea';
export const actions=Object.freeze(['rfl','simp','intros; omega','decide','simp_all; omega','exact?','grind']);
export const partitions=Object.freeze({Function:'train',Decidable:'train',Except:'train',Rat:'dev',Char:'test',Vector:'test',BitVec:'test'});
const allowed=new Set(['propext','Classical.choice','Quot.sound']);
const sha=x=>createHash('sha256').update(x).digest('hex');
function eligible(r){
 return r&&Object.hasOwn(partitions,r.family)&&typeof r.name==='string'&&/^[A-Za-z][A-Za-z0-9_'.]*$/.test(r.name)&&
 !/(?:\._|\.Internal\.|\.eq_\d|\.congr_simp|\.inst)/.test(r.name)&&typeof r.type==='string'&&r.type.length<=600&&
 !/⋯|sorry|^True$|^\s*Type\b|^\s*Sort\b|(?:Type|Sort)\s+\(/.test(r.type)&&Array.isArray(r.axioms)&&r.axioms.every(a=>allowed.has(a))&&Array.isArray(r.dependencies);
}
export function prepareLessons(raw){
 if(sha(raw)!==CORE_SHA)throw Error('Core source corpus digest mismatch');
 const rs=raw.trim().split('\n').map(JSON.parse);
 if(rs.length!==559||new Set(rs.map(r=>r.name)).size!==559)throw Error('Unexpected pinned inventory');
 const seen=new Set(),dedup=[];
 for(const r of rs)if(eligible(r)&&!seen.has(r.type)){seen.add(r.type);dedup.push(r);}
 const tasks=[];
 for(const [family,split] of Object.entries(partitions)){
  const pool=dedup.filter(r=>r.family===family).sort((a,b)=>sha(a.name).localeCompare(sha(b.name)));
  const offset=0; // first block of newly audited families
  if(pool.length<offset+6)throw Error('Insufficient eligible family '+family);
  for(const [i,r] of pool.slice(offset,offset+6).entries())tasks.push({id:family.toLowerCase()+'-expanded-'+(offset+i+1),family,split,sourceDeclaration:r.name,statement:r.type,statementHash:sha(r.type),originalAxioms:r.axioms,dependencyHash:sha(JSON.stringify(r.dependencies))});
 }
 // The direct proof dependency inventory must not contain an evaluated target in a training declaration.
 const evaluated=new Set(tasks.filter(t=>t.split!=='train').map(t=>t.sourceDeclaration));
 const byName=new Map(rs.map(r=>[r.name,r]));
 for(const t of tasks.filter(t=>t.split==='train'))if(byName.get(t.sourceDeclaration).dependencies.some(d=>evaluated.has(d)))throw Error('Direct held-out dependency in training');
 return tasks;
}
function proofSource(task,tactic){
 // Use the actual elaborated type of the pinned declaration. Never reparse a
 // pretty-printed dependent type or silently change overloaded notation.
 return 'import Lean\nopen Lean Elab Term Meta\nelab "axiomTypeOf% " n:ident : term => do\n  inferType (← mkConstWithFreshMVarLevels n.getId)\nset_option maxHeartbeats 200000\nset_option warningAsError true\ntheorem axiom_corpus_task : axiomTypeOf% '+task.sourceDeclaration+' := by\n  '+tactic+'\n#print axioms axiom_corpus_task\n';
}

function audit(out){
 const ls=out.split(/\r?\n/).map(x=>x.trim()).filter(x=>/^'axiom_corpus_task' (depends on axioms:|does not depend on any axioms)/.test(x));
 if(ls.length!==1)return null;
 if(ls[0]==="'axiom_corpus_task' does not depend on any axioms")return [];
 const m=ls[0].match(/^'axiom_corpus_task' depends on axioms: \[([^\]]*)\]$/);if(!m)return null;
 const ax=m[1].split(',').map(x=>x.trim()).filter(Boolean);return ax.every(x=>allowed.has(x))?ax:null;
}
async function check(task,tactic,lean){
 const dir=fs.mkdtempSync(join(tmpdir(),'axiom-core-lesson-'));
 const source=proofSource(task,tactic),file=join(dir,'Task.lean');
 fs.writeFileSync(file,source,{mode:0o600});const start=performance.now();
 try{
  const result=await new Promise(resolve=>{
   const p=spawn(lean,['--threads=1','--memory=2048',file],{cwd:dir,env:{PATH:process.env.PATH||'/usr/bin:/bin',HOME:dir,LANG:'C.UTF-8'}});
   let out='',unavailable=false;const add=d=>{out+=String(d);if(out.length>262144){unavailable=true;p.kill('SIGKILL');}};
   p.stdout.on('data',add);p.stderr.on('data',add);
   const timer=setTimeout(()=>{unavailable=true;p.kill('SIGKILL');},10000);
   p.on('error',()=>{clearTimeout(timer);resolve({exit:null,out,unavailable:true});});
   p.on('close',exit=>{clearTimeout(timer);resolve({exit,out,unavailable});});
  });
  const failure=result.unavailable||result.exit===null||/excessive memory consumption|maximum heartbeat|maximum recursion depth|out of memory/i.test(result.out);
  const ax=audit(result.out);const verified=!failure&&result.exit===0&&ax!==null;
  return {status:verified?'verified':failure?'unavailable':'rejected',axioms:verified?ax:null,sourceHash:sha(source),ms:Math.round(performance.now()-start),diagnostic:result.out.replaceAll(file,'Task.lean').trim().slice(0,240)};
 }finally{fs.rmSync(dir,{recursive:true,force:true});}
}
export async function runCoreLessons(raw,lean='lean'){
 const version=execFileSync(lean,['--version'],{encoding:'utf8',timeout:5000}).trim();
 if(!version.includes('4.37.0-rc2')||!version.includes(PIN))throw Error('Pinned Lean unavailable');
 const tasks=prepareLessons(raw),out=Array(tasks.length);let next=0;
 await Promise.all(Array.from({length:2},async()=>{while(next<tasks.length){
  const i=next++,task=tasks[i];
  // Positive provenance control: typechecks an exact reference to the existing
  // declaration, never included as a student tactic/action or evaluation success.
  const control=await check(task,'exact @'+task.sourceDeclaration,lean);
  const attempts=[];
  for(const tactic of actions)attempts.push({tactic,...await check(task,tactic,lean)});
  const matches=control.status==='verified'&&JSON.stringify([...control.axioms].sort())===JSON.stringify([...task.originalAxioms].sort());
  out[i]={...task,control,attempts,admitted:matches};
 }}));
 const summary=Object.fromEntries(['train','dev','test'].map(split=>{
  const rows=out.filter(t=>t.split===split),admitted=rows.filter(r=>r.admitted);
  return [split,{selected:rows.length,admitted:admitted.length,controlVerified:rows.filter(r=>r.control.status==='verified').length,verifiedActions:admitted.reduce((n,r)=>n+r.attempts.filter(a=>a.status==='verified').length,0),allAttempts:rows.length*actions.length,unavailable:rows.reduce((n,r)=>n+r.attempts.filter(a=>a.status==='unavailable').length,0),solvable:admitted.filter(r=>r.attempts.some(a=>a.status==='verified')).length,fixed:Object.fromEntries(actions.map(t=>[t,admitted.filter(r=>r.attempts.some(a=>a.tactic===t&&a.status==='verified')).length]))}];
 }));
 return {version,sourceCorpusSha256:CORE_SHA,selectionSha256:sha(JSON.stringify(tasks)),summary,rows:out};
}

/** Validate frozen evidence before a separate training/evaluation process reads it.
 * This checks schema and source commitments, not a replacement for native replay.
 */
export function validateCoreLessonReadout(raw,readout){
 const tasks=prepareLessons(raw);
 if(readout?.sourceCorpusSha256!==CORE_SHA||readout.selectionSha256!==sha(JSON.stringify(tasks))||
    typeof readout.version!=='string'||!readout.version.includes(PIN)||!Array.isArray(readout.rows)||readout.rows.length!==tasks.length)throw Error('Readout provenance mismatch');
 function check(r,expectedHash){
  if(!r||!['verified','rejected','unavailable'].includes(r.status)||r.sourceHash!==expectedHash||
     !Number.isSafeInteger(r.ms)||r.ms<0||typeof r.diagnostic!=='string'||
     (r.status==='verified'?(!Array.isArray(r.axioms)||r.axioms.some(a=>!allowed.has(a))):r.axioms!==null))throw Error('Invalid attempt evidence');
 }
 for(let i=0;i<tasks.length;i++){
  const task=tasks[i],row=readout.rows[i];
  if(!row||Object.keys(task).some(k=>JSON.stringify(row[k])!==JSON.stringify(task[k]))||!Array.isArray(row.attempts)||row.attempts.length!==actions.length)throw Error('Task matrix mismatch');
  check(row.control,sha(proofSource(task,'exact @'+task.sourceDeclaration)));
  row.attempts.forEach((a,j)=>{if(a.tactic!==actions[j])throw Error('Tactic matrix mismatch');check(a,sha(proofSource(task,a.tactic)));});
  const admitted=row.control.status==='verified'&&JSON.stringify([...row.control.axioms].sort())===JSON.stringify([...task.originalAxioms].sort());
  if(row.admitted!==admitted)throw Error('Inconsistent admission');
 }
 return readout.rows;
}
// Teacher training never receives the target declaration name, control proof,
// held-out families, outcomes from unavailable attempts, or diagnostics as labels.
export function trainingExamples(raw,readout){
 return validateCoreLessonReadout(raw,readout).filter(r=>r.admitted&&r.split==='train').flatMap(r=>r.attempts.filter(a=>a.status!=='unavailable').map(a=>({id:r.id,family:r.family,statement:r.statement,tactic:a.tactic,status:a.status})));
}


/** Fixed held-out task replay: actual native ordered attempts, no arbitrary code. */
export async function replayCostOrder(raw,id,order,lean='lean'){
 const version=execFileSync(lean,['--version'],{encoding:'utf8',timeout:5000}).trim();
 if(!version.includes('4.37.0-rc2')||!version.includes(PIN))throw Error('Pinned Lean unavailable');
 const task=prepareLessons(raw).find(x=>x.id===id&&x.split==='test');
 if(!task||!Array.isArray(order)||order.length!==actions.length||new Set(order).size!==actions.length||order.some(a=>!actions.includes(a)))throw Error('Unsupported task/order');
 const attempts=[],start=performance.now();
 for(const tactic of order){const res=await check(task,tactic,lean);attempts.push({tactic,...res});if(res.status==='verified')break;}
 return {id,order,attempts,solved:attempts.some(a=>a.status==='verified'),elapsedMs:Math.round(performance.now()-start)};
}

if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){
 try{const raw=fs.readFileSync(process.argv[2]||'corpus/lean-core-expanded-4.37-rc2.jsonl','utf8');console.log(JSON.stringify(await runCoreLessons(raw,process.env.AXIOM_LEAN_BIN||'lean'),null,2));}
 catch(e){console.error(String(e.message||e));process.exitCode=2;}
}
