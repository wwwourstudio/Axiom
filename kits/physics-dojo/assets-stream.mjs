// Uncle Ted. Demand-loaded approved asset references; lightweight leases avoid duplicated shared meshes.
export function createStreamCache({catalog,load,dispose=()=>{},maxEntries=4}){
 if(!Array.isArray(catalog)||typeof load!=='function'||!Number.isInteger(maxEntries)||maxEntries<1||maxEntries>64)throw Error('invalid stream config');
 const byId=new Map();for(const a of catalog){if(!a||!/^[-a-z0-9]+$/.test(a.id)||byId.has(a.id)||a.license!=='CC0-1.0'||!/^assets\/[a-z0-9/_-]+\.glb$/.test(a.path)||a.path.includes('..')||!/^[a-f0-9]{64}$/.test(a.sha256)||!/^https:\/\//.test(a.source))throw Error('asset not approved');byId.set(a.id,Object.freeze({...a}))}
 const entries=new Map();let tick=0,loads=0,hits=0,evictions=0;
 function evict(){let victim;for(const [id,e] of entries)if(e.refs===0&&e.ready&&(!victim||e.last<victim[1].last))victim=[id,e];if(!victim)return false;entries.delete(victim[0]);dispose(victim[1].value);evictions++;return true}
 async function acquire(id){const a=byId.get(id);if(!a)throw Error('unknown or unapproved asset');let e=entries.get(id);if(e){hits++;}else{while(entries.size>=maxEntries)if(!evict())throw Error('all cache entries leased');e={refs:0,last:++tick,ready:false};entries.set(id,e);loads++;e.promise=Promise.resolve().then(()=>load(a)).then(value=>{e.ready=true;e.value=value;return value},err=>{entries.delete(id);throw err})}e.refs++;e.last=++tick;try{const value=await e.promise;let released=false;return {id,value,release(){if(released)return;released=true;e.refs--;e.last=++tick}}}catch(err){e.refs--;throw err}}
 function resolve(description){if(typeof description!=='string'||description.length>120)throw Error('invalid request');const words=new Set(description.toLowerCase().match(/[a-z0-9]+/g)||[]);const matches=[];for(const a of byId.values()){const terms=[...a.id.split('-'),...(a.tags||[])];let score=terms.filter(t=>words.has(t)).length;if(score)matches.push({id:a.id,score})}return matches.sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id)).map(x=>x.id)}
 function stats(){return{resident:entries.size,leased:[...entries.values()].reduce((s,e)=>s+e.refs,0),loads,hits,evictions}}
 function clearIdle(){while(evict()){}}
 return Object.freeze({acquire,resolve,stats,clearIdle});
}
export function makeLessonSlots(core,experiment,allowed,seed){
 if(!Array.isArray(core)||core.length!==9||!Array.isArray(allowed)||!Number.isSafeInteger(seed)||!Number.isSafeInteger(seed*10+9))throw Error('nine standard slots required');const set=new Set(allowed);const validate=k=>{if(typeof k!=='string'||!set.has(k))throw Error('unknown lesson');return k};return [...core.map((kind,i)=>({slot:i,kind:validate(kind),seed:seed*10+i,experimental:false})),{slot:9,kind:validate(experiment),seed:seed*10+9,experimental:true}];
}
