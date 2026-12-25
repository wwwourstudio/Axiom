// Uncle Ted. — original bounded UI fixture tournament; no live system or external data.
const {chromium}=require('playwright');
const fs=require('node:fs');
const assert=require('node:assert/strict');
const base={id:'baseline',label:'Fixed width and low contrast',width:'460px',fg:'#929aa5',bg:'#ffffff',muted:'#9aa1ab',button:'#b7c5d5',buttonFg:'#ffffff',pad:16,gap:12,control:30,font:14,focus:false,reserve:0,layout:'grid',wrap:false};
const defaults={width:'min(100%, 620px)',fg:'#182437',bg:'#ffffff',muted:'#46566e',button:'#164e63',buttonFg:'#ffffff',pad:16,gap:10,control:46,font:16,focus:true,reserve:88,layout:'grid',wrap:true};
const edits=[
 ['01','Responsive only',{fg:base.fg,muted:base.muted,button:base.button,buttonFg:base.buttonFg}],
 ['02','Compact control experiment',{control:32,pad:12,gap:8}],
 ['03','No focus ring',{focus:false}],
 ['04','Auto-height status region',{reserve:0}],
 ['05','Rigid desktop row',{layout:'rigid',wrap:false}],
 ['06','Accessible spacious',{pad:24,gap:16,control:50}],
 ['07','Accessible compact',{pad:12,gap:8,control:44}],
 ['08','Stacked actions',{layout:'stack',pad:16,gap:10}],
 ['09','Dark palette',{fg:'#f0f5ff',bg:'#142237',muted:'#b9c8df',button:'#dceeff',buttonFg:'#142237',pad:16,gap:10}],
 ['10','Larger reading type',{font:18,pad:18,gap:12,control:48}]
].map(([id,label,changes])=>({...defaults,id,label,...changes}));
const modules=['evidence','quote'];
const cases=[
 {name:'normal',title:'Independent evidence record',source:'Reference sample 042, offline fixture.',quote:'Local preview estimate; no real execution.'},
 {name:'long',title:'Independent reproducibility evidence for the difficult boundary case',source:'Artifact identifier: SHA256-0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef',quote:'This longer planning estimate includes all stated units, with an explicit ceiling and confirmation.'}
];
function html(module,c,v){
 const evidence='<h1>'+c.title+'</h1><p class="muted"><strong>Source:</strong> '+c.source+'</p><p>Result: 12 checks passed in this fictional fixture.</p><button id="primary" aria-controls="status" aria-expanded="false">Show details</button><div id="status" class="status muted" role="status" aria-live="polite"></div>';
 const quote='<h1>Preview a research quote</h1><p class="muted">'+c.quote+'</p><label for="units">Sample units (1–5)</label><select id="units"><option>1</option><option>2</option><option>3</option><option>4</option><option>5</option></select><p>Estimate: <output id="estimate" for="units">$2.00</output> · maximum $10.00</p><label class="consent"><input id="consent" type="checkbox"> Confirm this local preview</label><button id="primary" disabled>Prepare preview</button><button id="cancel">Reset</button><div id="status" class="status muted" role="status" aria-live="polite"></div>';
 const script=module==='evidence'? `const primary=document.querySelector('#primary'),status=document.querySelector('#status'); primary.onclick=()=>{const open=primary.getAttribute('aria-expanded')==='true';primary.setAttribute('aria-expanded',String(!open));primary.textContent=open?'Show details':'Hide details';status.textContent=open?'':'Fictional evidence: 12/12 sample checks. This is not a native proof or execution.';};` :
 `const units=document.querySelector('#units'),consent=document.querySelector('#consent'),primary=document.querySelector('#primary'),estimate=document.querySelector('#estimate'),status=document.querySelector('#status');function update(){estimate.textContent='$'+(Number(units.value)*2).toFixed(2);primary.disabled=!consent.checked;};units.onchange=()=>{consent.checked=false;status.textContent='';update()};consent.onchange=()=>{if(!consent.checked)status.textContent='';update()};primary.onclick=()=>{if(consent.checked)status.textContent='Local preview prepared. No job sent and no charge made.';};document.querySelector('#cancel').onclick=()=>{units.value='1';consent.checked=false;status.textContent='';update()};`;
 return '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Original fixture</title><style>'+
 `*{box-sizing:border-box}body{margin:0;background:#e5ebf3;font-family:system-ui,sans-serif;padding:12px}main{width:${v.width};margin:auto;padding:${v.pad}px;display:grid;gap:${v.gap}px;background:${v.bg};color:${v.fg};border-radius:16px;font-size:${v.font}px;line-height:1.5;overflow-wrap:${v.wrap?'anywhere':'normal'}}h1{font-size:1.35em;line-height:1.2;margin:0}p{margin:0}.muted{color:${v.muted}}button,select{font:inherit;min-height:${v.control}px;max-width:100%;color:${v.buttonFg};background:${v.button};border:1px solid #7d8da3;border-radius:8px;padding:6px 12px;cursor:pointer}button:disabled{opacity:.75;cursor:not-allowed}select{width:100%}.consent{display:flex;align-items:center;min-height:${v.control}px;gap:10px}.consent input{width:24px;height:24px;flex:none}.status{min-height:${v.reserve}px}.status:empty::before{content:"";}main[data-layout=rigid]{width:560px}main[data-layout=stack] button{width:100%}main[data-layout=grid] button{justify-self:start}button:focus-visible,select:focus-visible,input:focus-visible{outline:${v.focus?'3px solid #f08335':'none'};outline-offset:2px}`+
 '</style></head><body><main data-layout="'+v.layout+'">'+(module==='evidence'?evidence:quote)+'</main><script>'+script+'</script></body></html>';
}
const viewports=[320,768,1280];
async function metrics(page){
 return page.evaluate(()=>{
  function rgb(s){return s.match(/[\d.]+/g).slice(0,3).map(Number)}
  function lum(c){return c.map(x=>{let y=x/255;return y<=.04045?y/12.92:((y+.055)/1.055)**2.4}).reduce((a,x,i)=>a+x*[.2126,.7152,.0722][i],0)}
  function contrast(a,b){let p=lum(rgb(a)),q=lum(rgb(b));return (Math.max(p,q)+.05)/(Math.min(p,q)+.05)}
  const main=document.querySelector('main'),mr=main.getBoundingClientRect(),cs=getComputedStyle(main),button=document.querySelector('#primary'),bs=getComputedStyle(button);
  const contrastMin=Math.min(contrast(cs.color,cs.backgroundColor),...Array.from(document.querySelectorAll('.muted')).map(x=>contrast(getComputedStyle(x).color,cs.backgroundColor)),contrast(bs.color,bs.backgroundColor));
  const over=Math.max(document.documentElement.scrollWidth-innerWidth,main.scrollWidth-main.clientWidth,0);
  const textOverflow=[...main.querySelectorAll('h1,p,label,button,select,.status')].some(x=>x.scrollWidth>x.clientWidth+1);
  const sizes=[...document.querySelectorAll('button,select,.consent')].map(x=>{let r=x.getBoundingClientRect();return Math.min(r.width,r.height)});
  const focus=document.activeElement,focusStyle=getComputedStyle(focus);
  return {overflow:over,textOverflow,contrast:+contrastMin.toFixed(3),minInteractivePx:+Math.min(...sizes).toFixed(2),fontPx:parseFloat(cs.fontSize),height:+mr.height.toFixed(2),focusRing:focusStyle.outlineStyle!=='none'&&parseFloat(focusStyle.outlineWidth)>=2};
 });
}
async function check(page,module,c,v,width){
 let errors=[];const error=e=>errors.push(e.message);page.on('pageerror',error);
 try{
 await page.goto('about:blank');await page.setViewportSize({width,height:960});await page.setContent(html(module,c,v));
 const before=await metrics(page);
 const semantics=await page.evaluate(m=>document.documentElement.lang==='en'&&document.querySelectorAll('main').length===1&&document.querySelectorAll('h1').length===1&&document.querySelector('#status').getAttribute('role')==='status'&&(m==='evidence'?document.querySelector('#primary').getAttribute('aria-controls')==='status':document.querySelector('label[for=units]')!==null&&document.querySelector('#consent').closest('label')!==null),module);
 await page.keyboard.press('Tab');let first=await page.evaluate(()=>document.activeElement.id);let firstFocus=(await metrics(page)).focusRing;
 let flow=false,tab=false,stable=false;
 if(module==='evidence'){
  await page.keyboard.press('Enter');let expanded=await page.locator('#primary').getAttribute('aria-expanded');let visible=(await page.locator('#status').textContent()).includes('12/12');let during=await metrics(page);
  await page.keyboard.press('Enter');let closed=(await page.locator('#primary').getAttribute('aria-expanded'))==='false'&&(await page.locator('#status').textContent())==='';
  flow=expanded==='true'&&visible&&closed;tab=first==='primary';stable=Math.abs(during.height-before.height)<=1;firstFocus=firstFocus&&(await metrics(page)).focusRing;
 }else{
  const initially=await page.locator('#primary').isDisabled();
  await page.locator('#units').selectOption('5');await page.keyboard.press('Tab');let second=await page.evaluate(()=>document.activeElement.id);firstFocus=firstFocus&&(await metrics(page)).focusRing;
  const quote=(await page.locator('#estimate').textContent())==='$10.00';
  await page.keyboard.press('Space');await page.keyboard.press('Tab');let third=await page.evaluate(()=>document.activeElement.id);firstFocus=firstFocus&&(await metrics(page)).focusRing;
  await page.keyboard.press('Enter');let visible=(await page.locator('#status').textContent()).includes('no charge');let during=await metrics(page);
  // Changing the estimate invalidates previous consent and clears the prepared preview.
  await page.locator('#units').selectOption('3');let invalid=(await page.locator('#primary').isDisabled())&&(await page.locator('#status').textContent())===''&&(await page.locator('#estimate').textContent())==='$6.00';
  await page.locator('#cancel').click();let reset=(await page.locator('#estimate').textContent())==='$2.00'&&await page.locator('#primary').isDisabled()&&(await page.locator('#status').textContent())==='';
  flow=initially&&quote&&visible&&invalid&&reset;tab=first==='units'&&second==='consent'&&third==='primary';stable=Math.abs(during.height-before.height)<=1;
 }
 const gates={noOverflow:before.overflow<=1&&!before.textOverflow,contrast:before.contrast>=4.5,target:before.minInteractivePx>=44,reading:before.fontPx>=16,focus:firstFocus,semantics,keyboard:tab,interaction:flow,stableStatus:stable,noJsErrors:errors.length===0};
 return {case:c.name,width,metrics:before,gates,failures:Object.keys(gates).filter(k=>!gates[k]),errors};
 }finally{page.off('pageerror',error)}
}
async function run(){
 const browser=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH||undefined});
 let networkRequests=0;
 const page=await browser.newPage();await page.route('**/*',r=>{networkRequests++;return r.abort()});
 let result={author:'Uncle Ted.',rounds:1,candidatesPerModule:10,engine:browser.version(),viewports,cases:cases.map(c=>c.name),networkRequests:null,modules:{}};
 try{
 for(const module of modules){
  let rows=[];
  for(const v of [base,...edits]){
   let tests=[];
   for(const c of cases)for(const w of viewports)tests.push(await check(page,module,c,v,w));
   const fail=[...new Set(tests.flatMap(t=>t.failures))];let maxHeight=Math.max(...tests.filter(t=>t.width===320).map(t=>t.metrics.height));
   rows.push({id:v.id,label:v.label,config:v,passed:fail.length===0,failures:fail,maxMobileHeight:maxHeight,tests});
  }
  let valid=rows.filter(r=>r.id!=='baseline'&&r.passed).sort((a,b)=>a.maxMobileHeight-b.maxMobileHeight||a.id.localeCompare(b.id));
  // No promotion if baseline already wins or no candidate meets every gate.
  let winner=valid.find(r=>!rows[0].passed||r.maxMobileHeight<rows[0].maxMobileHeight);
  result.modules[module]={baseline:rows[0],candidates:rows.slice(1),winner:winner?.id||null,selection:'All gates across every frozen case; minimize worst 320px height; tie by ID; retain baseline if it meets gates and no strictly shorter candidate.'};
  if(winner)fs.writeFileSync(module+'-winner.html',html(module,cases[0],winner.config));
 }
 result.networkRequests=networkRequests;
 assert.equal(networkRequests,0);
 fs.writeFileSync('readout.json',JSON.stringify(result)+'\n');
 console.log(JSON.stringify({engine:result.engine,networkRequests,modules:Object.fromEntries(Object.entries(result.modules).map(([m,r])=>[m,{baseline:r.baseline.failures,winner:r.winner,candidates:r.candidates.map(c=>[c.id,c.passed,c.failures,c.maxMobileHeight])}]))},null,2));
 }finally{await browser.close()}
}
if(require.main===module)run().catch(e=>{console.error(e);process.exitCode=1});
module.exports={html,base,edits,cases};

