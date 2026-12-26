/**
 * Axiom console view model only. No credential, connection, or execution capability.
 * A trusted host must verify Firebase auth and construct the scoped metadata view.
 * The browser must not use this rendering validation as authorization.
 */
export const VERSION = 'axiom.console.v1';
const EMPTY = Object.freeze({ schema: VERSION, state: 'unconfigured', sites: Object.freeze([]), keys: Object.freeze([]), receipts: Object.freeze([]), license: null });
const ident = v => typeof v === 'string' && /^[a-zA-Z0-9_-]{1,80}$/.test(v);
const label = v => typeof v === 'string' && v.length > 0 && v.length <= 100 && !/[\u0000-\u001f\u007f]/.test(v);
const iso = v => typeof v === 'string' && /^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}\.\d{3}Z$/.test(v) && Number.isFinite(Date.parse(v)) && new Date(v).toISOString()===v;
const exact = (v, keys) => v && typeof v==='object' && !Array.isArray(v) && Object.keys(v).length===keys.length && keys.every(k=>Object.hasOwn(v,k));
const rows = (v, max) => Array.isArray(v) && v.length <= max;
const unique = a => new Set(a).size === a.length;
const oneOf=(v, options)=>options.includes(v);
const onlyScopes=['status.read','help.metadata','receipt.read'];
export function consoleView(raw) {
  if (!exact(raw,['schema','state','sites','keys','receipts','license']) || raw.schema!==VERSION || !oneOf(raw.state,['unconfigured','signed-out','loading','connected','unavailable'])) return EMPTY;
  const inactive=raw.state!=='connected';
  if(!rows(raw.sites,50)||!rows(raw.keys,100)||!rows(raw.receipts,100)) return EMPTY;
  if(inactive) return {...EMPTY,state:raw.state};
  if(!raw.sites.every(s=>exact(s,['id','name','status','pairing'])&&ident(s.id)&&label(s.name)&&oneOf(s.status,['active','suspended'])&&oneOf(s.pairing,['not-paired','paired','expired','revoked']))||!unique(raw.sites.map(s=>s.id)))return EMPTY;
  const sites = new Set(raw.sites.map(s=>s.id));
  if(!raw.keys.every(k=>exact(k,['id','siteId','label','status','createdAt','expiresAt','scopes'])&&ident(k.id)&&sites.has(k.siteId)&&label(k.label)&&oneOf(k.status,['active','revoked','expired'])&&iso(k.createdAt)&&iso(k.expiresAt)&&Date.parse(k.createdAt)<Date.parse(k.expiresAt)&&rows(k.scopes,3)&&k.scopes.length>0&&unique(k.scopes)&&k.scopes.every(scope=>onlyScopes.includes(scope)))||!unique(raw.keys.map(k=>k.id)))return EMPTY;
  if(!raw.receipts.every(r=>exact(r,['id','siteId','at','outcome'])&&ident(r.id)&&sites.has(r.siteId)&&iso(r.at)&&oneOf(r.outcome,['accepted','blocked','unavailable']))||!unique(raw.receipts.map(r=>r.id)))return EMPTY;
  if(raw.license!==null&&!(exact(raw.license,['status','renewsAt'])&&oneOf(raw.license.status,['trial','active','expired','unavailable'])&&(raw.license.renewsAt===null||iso(raw.license.renewsAt))))return EMPTY;
  return structuredClone(raw);
}
const messages={'unconfigured':'Firebase project not connected. No sites or keys can be managed yet.','signed-out':'Sign in with the verified owner account to review site metadata.','loading':'Checking your scoped console connection.','unavailable':'The trusted console service is unavailable.','connected':'Owner-scoped metadata only. Key and pairing controls remain unavailable until their trusted endpoints qualify.'};
export function mountConsole(target, input) {
 const v=consoleView(input),d=target.ownerDocument;
 target.replaceChildren();target.classList.add('axiom-console');
 const element=(tag,text,parent=target)=>{const n=d.createElement(tag);n.textContent=text;parent.append(n);return n;};
 element('p','AXIOM / DEVELOPER CONSOLE').className='eyebrow';
 element('h2','Manage your Axiom connections.');
 const status=element('p',messages[v.state]);status.setAttribute('role','status');
 const card=(heading,description)=>{const section=d.createElement('section');target.append(section);element('h2',heading,section);element('p',description,section);return section;};
 const sites=card('Sites & desktop pairing','Each authorized site has an independent Dojo connection.');
 for(const s of v.sites) element('p',s.name+' · '+s.status+' · '+s.pairing,sites);
 const keys=card('API keys','Scoped metadata only. Key values never appear in this view.');
 for(const k of v.keys) element('p',k.label+' · '+k.siteId+' · '+k.status+' · expires '+k.expiresAt,keys);
 const receipt=card('Usage & receipts','Receipts are service evidence, not proof of model execution or charges.');
 for(const r of v.receipts) element('p',r.siteId+' · '+r.outcome+' · '+r.at,receipt);
 const license=card('License',v.license===null?'No verified license record available.':v.license.status+' · '+(v.license.renewsAt?'renewal '+v.license.renewsAt:'renewal not provided'));
 const controls=[['Register site',sites],['Pair desktop',sites],['Issue scoped key',keys],['Revoke key',keys],['Review renewal',license]];
 for(const [name,section] of controls){const b=element('button',name,section);b.type='button';b.disabled=true;b.title='Requires a verified trusted service';}
 return v.state;
}
