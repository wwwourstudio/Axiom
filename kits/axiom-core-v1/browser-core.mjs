// Browser/Node port of Axiom compact typed inference. No model calls, tools, writes, or network.
export const AXIOM_SOURCE_COMMIT = 'fbef32f272171294f08fa34fde93811fb90cde36';
export const AXIOM_ARTIFACTS = Object.freeze({
  teacher: Object.freeze({path:'models/math-school-v1/teacher-checkpoint.json',sha256:'4d78593fa9b1851af418bf2c50d5bcfc4bfe8841e3396d09b805a3f3ae494565'}),
  heads: Object.freeze({path:'evidence/neo-research-frontiers/neo-multimodal-runtime/heads.json',sha256:'d6d49848c573438edfbc6aaf28c2e3c6011b17ad170bfb3416c423596ee7c299'})
});
const unsupported = (reason='JEPA must provide a supported typed brief.') => ({status:'unsupported',reason});
const dot = (a,b) => a.reduce((s,x,i)=>s+x*b[i],0);
const linear = (w,b,v) => w.map((row,i)=>dot(row,v)+b[i]);
const argmax = v => v.reduce((best,x,i)=>x>v[best]?i:best,0);
const clip = v => Math.max(0,Math.min(1,v));
const mean = v => v.reduce((a,b)=>a+b,0)/v.length;
function features(text,n) {
  let s=text.toLowerCase();
  if(n===128)s=s.replace(/[^a-z0-9 ]/g,' ');
  const chars=Array.from(s),v=Array(n).fill(0);
  for(let i=0;i+2<chars.length;i++){
    let h=2166136261;
    for(let j=0;j<3;j++)h=Math.imul(h^chars[i+j].codePointAt(0),16777619)>>>0;
    v[h%n]++;
  }
  const norm=Math.max(1,Math.hypot(...v));return v.map(x=>x/norm);
}
async function readPinned(bytes,sha256){
  if(!(bytes instanceof Uint8Array)||bytes.byteLength===0||bytes.byteLength>100000)throw new Error('Invalid Axiom artifact bytes');
  // Copy first: external callers cannot race mutation against hash/parse.
  const own=new Uint8Array(bytes);
  const digest=Array.from(new Uint8Array(await globalThis.crypto.subtle.digest('SHA-256',own)),v=>v.toString(16).padStart(2,'0')).join('');
  if(digest!==sha256)throw new Error('Axiom artifact digest mismatch');
  return JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(own));
}
export async function createAxiomCore({teacherBytes,headsBytes}){
  const [checkpoint,heads]=await Promise.all([readPinned(teacherBytes,AXIOM_ARTIFACTS.teacher.sha256),readPinned(headsBytes,AXIOM_ARTIFACTS.heads.sha256)]);
  if(checkpoint.version!=='experimental-actual-math-curriculum-jepa-v1')throw new Error('Unsupported student-state schema');
  const t=checkpoint.teacher;
  const plan=state=>{
    if(!Array.isArray(state)||state.length!==6||!state.every(x=>typeof x==='number'&&Number.isFinite(x)&&x>=0&&x<=1))return unsupported('Supply six measured student state values in [0,1].');
    const z=linear(t.e,t.eb,state).map(Math.tanh);
    const predicted_states=[0,1,2].map(a=>linear(t.d,t.db,linear(t.p,t.pb,[...z,...[0,1,2].map(i=>Number(a===i))]).map(Math.tanh)));
    const scores=predicted_states.map(v=>mean(v.slice(0,3).map(clip))+.25*mean(v.slice(3).map(clip)));
    const action=argmax(scores);
    return {measured_state:[...state],predicted_states,scores,subject:['Nat','Int','Bool'][action],action};
  };
  const dispatch=request=>{
    if(!request||typeof request!=='object'||Array.isArray(request))return unsupported();
    if(request.kind==='teacher_plan')return plan(request.state);
    if(request.kind==='math_proposal'){
      if(typeof request.goal!=='string'||!request.goal||request.goal.length>4096)return unsupported('Supply a nonempty math goal of at most 4096 UTF-16 code units.');
      const v=features(request.goal,64),p=heads.math.base;
      const q=linear(p.weights.w,p.weights.b,v).map((x,i)=>x+dot(heads.math.adapter[i],[...v,1]));
      return {status:'proposal',tactic:p.actions[argmax(q)],verified:false};
    }
    if(request.kind==='rust_proposal'){
      if(typeof request.question!=='string'||!request.question||request.question.length>4096)return unsupported('Supply a nonempty Rust question of at most 4096 UTF-16 code units.');
      const v=[...features(request.question,128),1],cfg=heads.rust;
      const routine=cfg.labels[argmax(cfg.weights.map(w=>dot(w,v)))];
      return {status:'proposal',routine,source:cfg.grammar[routine],verified:false};
    }
    return unsupported('This compact browser runtime supports teacher_plan, math_proposal and rust_proposal only. No chat, vision, training, or execution.');
  };
  return Object.freeze({sourceCommit:AXIOM_SOURCE_COMMIT,capabilities:Object.freeze(['teacher_plan','math_proposal','rust_proposal']),dispatch});
}
