/**
 * Original procedural non-music city sound-effect primitives.
 * Pure offline Float32 PCM; no sampled recordings, speech, AI, browser playback,
 * actual traffic control, network or autonomous behavior. Fictional game only.
 */
const TAU=2*Math.PI;
const MAX_EVENTS=12, MAX_SECONDS=8;
const TYPES=Object.freeze({
  engine_car:{duration:1.5,freq:82,gain:.20,kind:'engine'},
  engine_bus:{duration:1.7,freq:47,gain:.22,kind:'engine'},
  engine_truck:{duration:1.8,freq:36,gain:.22,kind:'engine'},
  engine_motorcycle:{duration:1.2,freq:120,gain:.16,kind:'engine'},
  horn_car:{duration:.42,freq:395,gain:.22,kind:'horn'},
  horn_bus:{duration:.62,freq:220,gain:.24,kind:'horn'},
  tire_pass:{duration:.95,freq:0,gain:.14,kind:'tire'},
  footstep:{duration:.27,freq:0,gain:.14,kind:'foot'},
  wind:{duration:2.0,freq:0,gain:.10,kind:'wind'},
  crowd_texture:{duration:1.5,freq:0,gain:.09,kind:'crowd'}
});
const finite=x=>typeof x==='number'&&Number.isFinite(x);
const between=(x,lo,hi)=>finite(x)&&x>=lo&&x<=hi;
const clamp=(x,lo,hi)=>Math.min(hi,Math.max(lo,x));
const smooth=x=>{x=clamp(x,0,1);return x*x*(3-2*x)};
const validPosition=p=>p&&typeof p==='object'&&between(p.x,-1e5,1e5)&&between(p.z,-1e5,1e5);
const validId=x=>typeof x==='string'&&x.length>0&&x.length<=64;
const hz=x=>Number.isSafeInteger(x)&&x>=8000&&x<=48000;
const envelope=(t,d,a=.02,r=.08)=>smooth(t/a)*smooth((d-t)/r);
function seedFor(id){let s=2166136261;for(const c of id){s^=c.codePointAt(0);s=Math.imul(s,16777619)}return s>>>0;}
function rng(seed){let s=seed;return ()=>{s=(Math.imul(s,1664525)+1013904223)>>>0;return s/4294967296*2-1};}
function validateEvent(e){
 return e&&validId(e.id)&&Object.hasOwn(TYPES,e.type)&&validPosition(e.position)&&(!e.endPosition||validPosition(e.endPosition))&&between(e.start,0,MAX_SECONDS)&&between(e.gain??1,0,1);
}
/** Independent mono SFX sample, deterministic seed, no persistent audio side effects. */
export function synthesize(type,{sampleRate=24000,id='effect',gain=1}={}){
 if(!Object.hasOwn(TYPES,type)||!hz(sampleRate)||!validId(id)||!between(gain,0,1))throw new RangeError('invalid effect');
 const spec=TYPES[type],n=Math.ceil(spec.duration*sampleRate),d=(n-1)/sampleRate,out=new Float32Array(n),noise=rng(seedFor(id+':'+type));
 let low=0,mid=0,phase=0;
 for(let i=0;i<n;i++){
  const t=i/sampleRate,u=t/d,white=noise();
  low+=(white-low)*(1-Math.exp(-TAU*140/sampleRate));
  mid+=(white-mid)*(1-Math.exp(-TAU*1600/sampleRate));
  let v=0,env=envelope(t,d);
  if(spec.kind==='engine'){
   const f=spec.freq*(.85+.45*Math.sin(Math.PI*u));
   phase+=TAU*f/sampleRate;
   v=.49*Math.sin(phase)+.24*Math.sin(phase*2)+.12*Math.sin(phase*3)+.08*low+.04*mid;
  }else if(spec.kind==='horn'){
   v=.54*Math.sin(TAU*spec.freq*t)+.31*Math.sin(TAU*spec.freq*1.19*t)+.08*Math.sin(TAU*spec.freq*2*t);
   env=envelope(t,d,.025,.10);
  }else if(spec.kind==='tire'){
   v=.56*(mid-low)+.25*white+.12*low;env*=Math.pow(Math.sin(Math.PI*u),.8);
  }else if(spec.kind==='foot'){
   const transient=Math.exp(-t*20)*smooth(t/.005);
   v=(.40*low+.32*mid+.18*white)*transient+.12*Math.sin(TAU*68*t)*transient;env=envelope(t,d,.004,.046);
  }else if(spec.kind==='wind'){
   v=(.65*low+.24*mid)*(.55+.45*Math.sin(Math.PI*u));env=envelope(t,d,.2,.3);
  }else if(spec.kind==='crowd'){
   // Deliberately abstract noise texture, no speech or vocal imitation.
   v=(.55*low+.29*mid)*(.7+.15*Math.sin(TAU*2.4*t)+.15*Math.sin(TAU*4.1*t));env=envelope(t,d,.15,.25);
  }
  out[i]=v*env*spec.gain*gain;
 }
 // Exact zero endpoints; no discontinuous start/end.
 out[0]=out[n-1]=0;
 return out;
}
/** Monotonic distance attenuation and equal-power direction; x right, z forward. */
export function spatialGains(position,listener){
 if(!validPosition(position)||!validPosition(listener)||!between(listener.yaw,-360000,360000))throw new RangeError('invalid spatial position');
 const dx=position.x-listener.x,dz=position.z-listener.z,distance=Math.hypot(dx,dz);
 const yaw=listener.yaw*Math.PI/180;
 const pan=distance===0?0:clamp((dx*Math.cos(yaw)-dz*Math.sin(yaw))/distance,-1,1);
 const attenuation=1/(1+(distance/8)**2);
 const angle=(pan+1)*Math.PI/4;
 return {left:attenuation*Math.cos(angle),right:attenuation*Math.sin(angle),distance,pan,attenuation};
}
/** Offline block for explicit app opt-in. No AudioContext, autoplay, timers, network. */
export function mixCity({events=[],listener={x:0,z:0,yaw:0},sampleRate=24000,seconds=2,enabled=false,mute=false,volume=.65}={}){
 if(!Array.isArray(events)||events.length>MAX_EVENTS||!events.every(validateEvent)||new Set(events.map(e=>e.id)).size!==events.length||!validPosition(listener)||!between(listener.yaw,-360000,360000)||!hz(sampleRate)||!between(seconds,.01,MAX_SECONDS)||!between(volume,0,1)||typeof enabled!=='boolean'||typeof mute!=='boolean')throw new RangeError('invalid or unbounded mix');
 const n=Math.ceil(seconds*sampleRate),left=new Float32Array(n),right=new Float32Array(n);
 if(!enabled||mute||volume===0)return {left,right,receipt:{sampleRate,frames:n,muted:!enabled||mute||volume===0,scheduled:0,prePeak:0,peak:0,limiterScale:1}};
 let scheduled=0;
 for(const event of events){
  const first=Math.floor(event.start*sampleRate);if(first>=n)continue;
  const mono=synthesize(event.type,{sampleRate,id:event.id,gain:event.gain??1});scheduled++;
  const end=event.endPosition||event.position;
  for(let i=0;i<mono.length&&first+i<n;i++){
   const u=i/Math.max(1,mono.length-1),pos={x:event.position.x+(end.x-event.position.x)*u,z:event.position.z+(end.z-event.position.z)*u};
   const g=spatialGains(pos,listener);
   left[first+i]+=mono[i]*g.left*volume;right[first+i]+=mono[i]*g.right*volume;
  }
 }
 let prePeak=0;for(let i=0;i<n;i++)prePeak=Math.max(prePeak,Math.abs(left[i]),Math.abs(right[i]));
 const limiterScale=prePeak>.98?.98/prePeak:1;
 let peak=0;
 for(let i=0;i<n;i++){left[i]*=limiterScale;right[i]*=limiterScale;peak=Math.max(peak,Math.abs(left[i]),Math.abs(right[i]));}
 return {left,right,receipt:{sampleRate,frames:n,muted:false,scheduled,prePeak,peak,limiterScale}};
}
export const effectTypes=Object.freeze(Object.keys(TYPES));
export const limits=Object.freeze({maxEvents:MAX_EVENTS,maxSeconds:MAX_SECONDS,defaultEnabled:false,sampleRateRange:[8000,48000]});
