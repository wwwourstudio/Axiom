/**
 * Bottleneck Prism – original, fictional puzzle interaction state.
 * No real worker, process, network, weapon, AI or renderer integration.
 * Logical screen-space rectangles are placeholder UI hit areas.
 * All counters are deterministic local simulation identifiers, not security tokens.
 */
const LEAVES=Object.freeze([
  Object.freeze({id:'balance',rect:[.10,.35,.30,.65],task:Object.freeze({kind:'sum',values:[3,7,5],ask:'Sum three light values'})}),
  Object.freeze({id:'pattern',rect:[.40,.35,.60,.65],task:Object.freeze({kind:'sequence',values:[2,4,6,8],ask:'Next light in an arithmetic pattern'})}),
  Object.freeze({id:'count',rect:[.70,.35,.90,.65],task:Object.freeze({kind:'countEven',values:[1,2,4,7,8],ask:'Count even light values'})})
]);
const ROOT=Object.freeze({id:'prism',rect:[.35,.35,.65,.65]});
const clone=x=>structuredClone(x);
const integer=x=>Number.isSafeInteger(x);
const aid=x=>typeof x==='string'&&x.length>0&&x.length<=80;
const point=x=>typeof x==='number'&&Number.isFinite(x)&&x>=0&&x<=1;
const inside=(r,x,y)=>x>=r[0]&&x<=r[2]&&y>=r[1]&&y<=r[3];
function checkTask(t,result){
  if(!integer(result))return false;
  if(t.kind==='sum')return result===t.values.reduce((a,b)=>a+b,0);
  if(t.kind==='sequence')return result===t.values.at(-1)+(t.values.at(-1)-t.values.at(-2));
  if(t.kind==='countEven')return result===t.values.filter(v=>v%2===0).length;
  return false;
}
export class BottleneckPrism {
  #epoch=0;#tick=0;#nextPulse=0;#seq=0;#phase='ready';#tokens=new Map;#actions=new Map;#workers=new Map;#leaves=new Map;#events=[];
  #cap;#cooldown;
  constructor({maxWorkers=2,cooldownTicks=3}={}){
    if(!integer(maxWorkers)||maxWorkers<1||maxWorkers>3||!integer(cooldownTicks)||cooldownTicks<1||cooldownTicks>60)throw new RangeError('bounded simulation options');
    this.#cap=maxWorkers;this.#cooldown=cooldownTicks;this.#fresh();
  }
  #fresh(){
    this.#epoch++;this.#phase='ready';this.#tick=0;this.#nextPulse=0;this.#seq=0;this.#tokens.clear();this.#workers.clear();this.#actions.clear();
    this.#events=[];this.#leaves=new Map(LEAVES.map(s=>[s.id,{id:s.id,status:'hidden',task:clone(s.task)}]));
    this.#record('reset',{phase:this.#phase});
  }
  #id(kind){return `${kind}:${this.#epoch}:${++this.#seq}`;}
  #record(type,details={}){const e={epoch:this.#epoch,tick:this.#tick,type,...clone(details)};this.#events.push(e);return clone(e);}
  #target(id){
    if(this.#phase==='ready'&&id===ROOT.id)return ROOT;
    if(this.#phase==='split'&&this.#leaves.get(id)?.status==='pending')return LEAVES.find(t=>t.id===id);
    return null;
  }
  #clearIfReady(){
    if(this.#phase==='split'&&[...this.#leaves.values()].every(l=>l.status==='verified')&&this.#workers.size===0){
      this.#phase='cleared';this.#record('parent_cleared',{verified:LEAVES.map(l=>l.id)});
    }
  }
  advance(ticks=1){
    if(!integer(ticks)||ticks<1||ticks>60||this.#tick>Number.MAX_SAFE_INTEGER-ticks-this.#cooldown)throw new RangeError('tick step');
    this.#tick+=ticks;return this.snapshot();
  }
  pick(input={}){
    if(!input||typeof input!=='object'||Array.isArray(input))return {ok:false,reason:'invalid_pick'};
    const {targetId,x,y}=input;
    if(!aid(targetId)||!point(x)||!point(y))return {ok:false,reason:'invalid_pick'};
    const t=this.#target(targetId);if(!t)return {ok:false,reason:'inactive_target'};
    // At most one latest pending selection prevents unbounded obsolete tokens.
    this.#tokens.clear();
    const token=this.#id('focus');const hit=inside(t.rect,x,y);
    this.#tokens.set(token,{targetId,hit});
    return {ok:true,token,targetId,hit,epoch:this.#epoch};
  }
  pulse(input={}){
    if(!input||typeof input!=='object'||Array.isArray(input))return {ok:false,reason:'invalid_action'};
    const {actionId,token}=input;
    if(!aid(actionId)||!aid(token))return {ok:false,reason:'invalid_action'};
    if(this.#actions.has(actionId))return {ok:false,reason:'duplicate_action',original:clone(this.#actions.get(actionId))};
    // Guard memory in this short, explicitly finite game; reset starts a fresh round.
    if(this.#actions.size>=256)return {ok:false,reason:'round_action_limit'};
    const record=result=>{this.#actions.set(actionId,clone(result));return result;};
    if(this.#phase==='cleared')return record({ok:false,reason:'round_cleared'});
    const p=this.#tokens.get(token);
    if(!p)return record({ok:false,reason:'stale_or_consumed_focus'});
    if(this.#tick<this.#nextPulse)return record({ok:false,reason:'cooldown',readyTick:this.#nextPulse});
    this.#tokens.delete(token);
    if(!this.#target(p.targetId))return record({ok:false,reason:'inactive_target'});
    this.#nextPulse=this.#tick+this.#cooldown;
    this.#record('pulse',{targetId:p.targetId,hit:p.hit,actionId});
    if(!p.hit)return record({ok:true,outcome:'miss',readyTick:this.#nextPulse});
    if(p.targetId===ROOT.id){
      this.#phase='split';for(const l of this.#leaves.values())l.status='pending';
      this.#record('split',{parent:ROOT.id,children:LEAVES.map(l=>l.id)});
      return record({ok:true,outcome:'split',readyTick:this.#nextPulse});
    }
    // Focusing a child selects it; only the independent arithmetic checker can verify it.
    return record({ok:true,outcome:'child_focused',targetId:p.targetId,readyTick:this.#nextPulse});
  }
  assign(targetId){
    if(this.#phase!=='split')return {ok:false,reason:'parent_not_split'};
    const l=this.#leaves.get(targetId);
    if(!l||l.status!=='pending')return {ok:false,reason:'leaf_unavailable'};
    if(this.#workers.size>=this.#cap)return {ok:false,reason:'worker_cap'};
    if(this.#workers.size>=3)return {ok:false,reason:'leaf_cap'};
    if(this.#events.length>=512)return {ok:false,reason:'round_event_limit'};
    const workerId=this.#id('visual-neo');this.#workers.set(workerId,targetId);l.status='assigned';
    this.#record('visual_worker_assigned',{workerId,targetId});
    return {ok:true,workerId,targetId,task:clone(l.task),epoch:this.#epoch};
  }
  complete(input={}){
    if(!input||typeof input!=='object'||Array.isArray(input))return {ok:false,reason:'invalid_result'};
    const {workerId,result}=input;
    const targetId=this.#workers.get(workerId);if(!targetId)return {ok:false,reason:'stale_or_unknown_worker'};
    const l=this.#leaves.get(targetId);if(l.status!=='assigned')throw new Error('invariant');
    this.#workers.delete(workerId);const verified=checkTask(l.task,result);l.status=verified?'verified':'pending';
    this.#record('visual_worker_returned',{workerId,targetId,verified});
    this.#clearIfReady();
    return {ok:true,verified,targetId,roundCleared:this.#phase==='cleared'};
  }
  cancel(workerId){
    const targetId=this.#workers.get(workerId);if(!targetId)return {ok:false,reason:'stale_or_unknown_worker'};
    this.#workers.delete(workerId);this.#leaves.get(targetId).status='pending';this.#record('visual_worker_cancelled',{workerId,targetId});
    return {ok:true,targetId};
  }
  reset(){this.#fresh();return this.snapshot();}
  snapshot(){
    return clone({epoch:this.#epoch,tick:this.#tick,phase:this.#phase,nextPulseTick:this.#nextPulse,maxWorkers:this.#cap,
      targets:this.#phase==='ready'?[{id:ROOT.id,status:'ready',rect:ROOT.rect}]:[...this.#leaves.values()].map(l=>({id:l.id,status:l.status,rect:LEAVES.find(s=>s.id===l.id).rect})),
      workers:[...this.#workers].map(([workerId,targetId])=>({workerId,targetId})),events:this.#events.slice(-64),
      eventCount:this.#events.length,limits:{simulated:true,realDispatch:false,network:false,renderer:false}});
  }
}
