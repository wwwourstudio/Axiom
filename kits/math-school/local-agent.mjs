// Axiom experimental offline local math-team runner. Author: Uncle Ted.
// Fixed task IDs and allowlisted proof tactics only. No network or arbitrary source execution.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
import {execute,listTasks} from './proof-runner.mjs';
export const MANIFEST=Object.freeze({version:'experimental-checked-tactics-v1',sha256:'e9f1dea9b102881663fc30d8103da3f0bed53b7e96a7fe9489ff2b7d897d0872',agents:10,parameterFormat:'JSON float arrays',qualified:false,scope:'fixed Lean math exercises'});
const D=68,H=16,tactics=['rfl','simp','intros; omega','decide'];
const finite=n=>typeof n==='number'&&Number.isFinite(n)&&Math.abs(n)<=1000;
const vector=(v,n)=>Array.isArray(v)&&v.length===n&&v.every(finite);
const dot=(a,b)=>a.reduce((z,v,i)=>z+v*b[i],0);
const sigmoid=x=>1/(1+Math.exp(-Math.max(-50,Math.min(50,x))));
export function loadCheckpoint(raw){
 if(typeof raw!=='string'||raw.length>100000||createHash('sha256').update(raw).digest('hex')!==MANIFEST.sha256)throw Error('Checkpoint digest mismatch');
 const c=JSON.parse(raw),b=c.base;
 if(c.version!==MANIFEST.version||!b||!Array.isArray(b.w)||b.w.length!==H||!b.w.every(v=>vector(v,D))||!vector(b.b,H)||!vector(b.v,H)||!finite(b.c)||!Array.isArray(c.adapters)||c.adapters.length!==MANIFEST.agents||new Set(c.adapters.map(x=>x.id)).size!==MANIFEST.agents||!c.adapters.every((x,i)=>x.id==='experimental-'+(i+1)&&vector(x.delta,H)&&finite(x.offset)))throw Error('Checkpoint schema mismatch');
 return c;
}
function features(statement,tactic){const f=Array(D).fill(0),s=statement.toLowerCase();for(let i=0;i<s.length-2;i++){let h=2166136261;for(const c of s.slice(i,i+3))h=Math.imul(h^c.charCodeAt(0),16777619);f[(h>>>0)%64]++;}const norm=Math.max(1,Math.sqrt(f.slice(0,64).reduce((z,v)=>z+v*v,0)));for(let i=0;i<64;i++)f[i]/=norm;f[64+tactics.indexOf(tactic)]=1;return f;}
export function rankTask(checkpoint,taskID,agentID){
 const task=listTasks().find(t=>t.id===taskID),adapter=checkpoint.adapters.find(x=>x.id===agentID);
 if(!task||!adapter)throw Error('Unknown task or agent ID');
 const {w,b,v,c}=checkpoint.base;
 return tactics.map(tactic=>{const f=features(task.statement,tactic),h=w.map((a,i)=>Math.tanh(dot(a,f)+b[i]));return {tactic,score:sigmoid(dot(h,v)+c+dot(h,adapter.delta)+adapter.offset)};}).sort((a,b)=>b.score-a.score);
}
function load(){return loadCheckpoint(fs.readFileSync(new URL('../../models/math-school-v1/checkpoint.json',import.meta.url),'utf8'));}
export function runTask({taskID,agentID='experimental-1',lean='lean',verify=false}={}){
 const checkpoint=load(),rank=rankTask(checkpoint,taskID,agentID);
 const result={manifest:MANIFEST,task:listTasks().find(t=>t.id===taskID),agentID,rank,proofVerified:false};
 if(verify){const proof=execute({lean,id:taskID,order:rank.map(x=>x.tactic)});result.proof=proof;result.proofVerified=proof.solved===1;}
 return result;
}
if(process.argv[1]&&import.meta.url===pathToFileURL(process.argv[1]).href){
 try{
  const [mode,taskID,agentID='experimental-1']=process.argv.slice(2);
  if(mode==='list')console.log(JSON.stringify({manifest:MANIFEST,agents:load().adapters.map(x=>x.id),tasks:listTasks()},null,2));
  else if(mode==='predict'||mode==='run'){const r=runTask({taskID,agentID,verify:mode==='run',lean:process.env.AXIOM_LEAN_BIN||'lean'});console.log(JSON.stringify(r,null,2));if(mode==='run'&&!r.proofVerified)process.exitCode=1;}
  else throw Error('Usage: local-agent.mjs list | predict <task-id> <agent-id> | run <task-id> <agent-id>');
 }catch(e){console.error(String(e.message||e));process.exitCode=2;}
}
