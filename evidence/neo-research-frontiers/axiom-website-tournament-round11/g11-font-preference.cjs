// Author: Uncle Ted. Actual browser default font preferences, bounded CSS variants.
const fs=require('fs'),crypto=require('crypto'),{chromium}=require('playwright-core');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex'),baseline=fs.readFileSync('g10-pinned-exact.html','utf8');
if(hash(baseline)!=='d15b9bb4d966a157ec2fb30febd2fdbe36f3822e955e5cd6226c3b1030926dc1')throw Error('G10 immutable mismatch');
const font='body{font-size:1rem}@media(min-width:760px){#home h1{font-size:2.75rem}}';
const reflow=n=>'.shell{container-type:inline-size}@container(max-width:'+n+'em){header{gap:6px}#research:not([hidden]){grid-template-columns:minmax(0,1fr)}#research>label,#search{grid-column:1/-1}#quote .card{grid-template-columns:minmax(0,1fr)}#quote .card>*{grid-column:1/-1!important;grid-row:auto!important}#units{width:min(100%,6rem);justify-self:start}#reset{justify-self:start;margin-inline-start:0}}';
const variants=[['G10',''],['rem-only',font],...([14,15,16,17].map(n=>['relative-stack-'+n,font+'\n'+reflow(n)]))];
const markup=css=>css?baseline.replace('</style>','\n'+css+'</style>'):baseline;
const widths=[320,360,390,430,600,759,760,768,899,900,1440];
async function measure(p,client,id,css,width,size,actions=true){
 await p.goto('about:blank');await p.setViewportSize({width,height:960});await p.setContent(markup(css));await client.send('Page.setFontSizes',{fontSizes:{standard:size,fixed:size}});await p.locator('#art').evaluate(x=>x.decode());
 await p.keyboard.press('Tab');
 const focus=await p.evaluate(()=>{const e=document.activeElement,r=e.getBoundingClientRect(),s=getComputedStyle(e),o=parseFloat(s.outlineWidth)+parseFloat(s.outlineOffset);let clearance=Infinity;for(const a of document.querySelectorAll('header strong,nav a')){if(a===e)continue;const b=a.getBoundingClientRect();const dx=Math.max(b.left-r.right,r.left-b.right),dy=Math.max(b.top-r.bottom,r.top-b.bottom);clearance=Math.min(clearance,Math.max(dx,dy)-o)}return {id:e.id,clearance,outlineWidth:parseFloat(s.outlineWidth)}});
 const routes={};
 for(const route of ['home','research','quote']){
  if(route!=='home'){await p.locator('#nav-'+route).click();await p.locator('#'+route).waitFor({state:'visible'});}
  routes[route]=await p.evaluate(route=>{
   const root=document.querySelector('#'+route),r=root.getBoundingClientRect(),cv=document.createElement('canvas').getContext('2d');
   function labelMetrics(el,text){const s=getComputedStyle(el),b=el.getBoundingClientRect();cv.font=s.font;return {id:el.id,width:b.width,height:b.height,font:parseFloat(s.fontSize),textWidth:cv.measureText(text).width,padding:parseFloat(s.paddingLeft)+parseFloat(s.paddingRight)+parseFloat(s.borderLeftWidth)+parseFloat(s.borderRightWidth),scroll:el.scrollWidth-el.clientWidth};}
   const controls=[...document.querySelectorAll('nav a,#'+route+' button,#'+route+' select,#'+route+' input:not([type=checkbox])')].filter(x=>x.getClientRects().length).map(x=>labelMetrics(x,x.placeholder??x.textContent));
   return {rootFont:parseFloat(getComputedStyle(document.documentElement).fontSize),bodyFont:parseFloat(getComputedStyle(document.body).fontSize),headingFont:parseFloat(getComputedStyle(root.querySelector('h1')).fontSize),height:r.height,overflow:document.documentElement.scrollWidth-innerWidth,sectionOverflow:root.scrollWidth-root.clientWidth,bad:[...root.querySelectorAll('*')].filter(x=>x.getClientRects().length&&x.getBoundingClientRect().right>r.right+.5).map(x=>x.id||x.tagName),controls};
  },route);
  if(actions&&route==='research'){await p.locator('#search').fill('geometry');const a=await p.locator('#search-result').textContent();await p.locator('#search').fill('unmatched sentinel');const b=await p.locator('#search-result').textContent();await p.locator('#search').fill('');await p.locator('#details').click();const d=await p.locator('#details').getAttribute('aria-expanded');await p.locator('#details').click();routes.research.actions=a==='1 records'&&b==='0 records'&&d==='true';}
  if(actions&&route==='quote'){const disabled=await p.locator('#prepare').isDisabled();await p.locator('#units').selectOption('5');await p.locator('#consent').check();await p.locator('#prepare').click();const status=await p.locator('#quote-status').textContent(),estimate=await p.locator('#estimate').textContent();await p.locator('#reset').click();routes.quote.actions=disabled&&status==='Local preview prepared. No job sent and no charge made.'&&estimate==='$10.00'&&await p.locator('#prepare').isDisabled();}
 }
 const controls=Object.values(routes).flatMap(r=>r.controls),find=id=>controls.find(x=>x.id===id),reset=find('reset'),search=find('search'),units=find('units');
 const scale=Object.entries(routes).every(([route,r])=>r.rootFont===size&&r.bodyFont===size&&Math.abs(r.headingFont-size*(route==='home'&&width>=760?2.75:1.5))<.01&&r.controls.every(c=>c.font===size));
 const geometry=Object.values(routes).every(r=>r.overflow===0&&r.sectionOverflow<=1&&!r.bad.length&&r.controls.every(c=>c.height>=44&&c.scroll<=1));
 const usability=reset.width>=reset.textWidth+reset.padding-.5&&search.width>=search.textWidth+search.padding-.5&&units.width>=units.font+units.padding+20&&focus.id==='nav-home'&&focus.clearance>=-.01&&focus.outlineWidth>=3;
 const interaction=!actions||(routes.research.actions&&routes.quote.actions);
 return {id,width,size,focus,routes,resetClearance:reset.width-reset.textWidth-reset.padding,searchClearance:search.width-search.textWidth-search.padding,unitsWidth:units.width,scale,geometry,usability,interaction,pass:scale&&geometry&&usability&&interaction};
}
(async()=>{const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox','--disable-dev-shm-usage']});try{const p=await b.newPage();let network=0;await p.route('**/*',r=>{network++;return r.abort()});const client=await p.context().newCDPSession(p);const initial=JSON.parse(fs.readFileSync('g11-initial-tournament.json','utf8')),rows=initial.rows,summary=initial.summary;
 // Initial smallest eligible threshold=15 failed held-out 360/20 focus (-3px).
 // Choose only among original eligible candidates, by independent larger
 // minimum focus clearance on the original tournament (17em), before fresh replay.
 const winner=summary.filter(s=>s.id!=='G10'&&s.all&&s.normalGeometryUnchanged).sort((a,b)=>b.minFocusClearance-a.minFocusClearance)[0];
 if(!winner||winner.id!=='relative-stack-17'||hash(baseline)!==initial.priorSha)throw Error('Original frozen result mismatch');
 const originalReplay=[];for(const size of [16,24,32])for(const w of widths)originalReplay.push(await measure(p,client,'original-replay',winner.css,w,size));
 if(!originalReplay.every(x=>x.pass))throw Error('Original replay fail');
 const candidate=markup(winner.css);if(candidate.replace(/<style>.*?<\/style>/s,'')!==baseline.replace(/<style>.*?<\/style>/s,''))throw Error('Non CSS changed');
 const fresh=[];for(const size of [20,28])for(const w of [320,321,360,390,430,759,760,899,900,1024,1920])fresh.push(await measure(p,client,'first-holdout-replay',winner.css,w,size));
 const untouched=[];for(const size of [18,22,26,30])for(const w of [320,340,360,390,430,768,1440])untouched.push(await measure(p,client,'untouched',winner.css,w,size));if(!untouched.every(x=>x.pass))throw Error('Untouched preference fail '+JSON.stringify(untouched.filter(x=>!x.pass).map(x=>[x.width,x.size,x.scale,x.geometry,x.usability,x.focus,x.resetClearance,x.searchClearance,x.unitsWidth])));
 if(!fresh.every(x=>x.pass))throw Error('Fresh preference fail '+JSON.stringify(fresh.filter(x=>!x.pass).map(x=>[x.width,x.size,x.scale,x.geometry,x.usability,x.focus,x.resetClearance,x.searchClearance,x.unitsWidth])));
 const screenshots=[];for(const [tag,css] of [['before',''],['after',winner.css]])for(const size of [16,32])for(const width of [320,390,768,1440])for(const route of ['home','research','quote']){
  await p.goto('about:blank');await p.setViewportSize({width,height:960});await p.setContent(markup(css));await client.send('Page.setFontSizes',{fontSizes:{standard:size,fixed:size}});await p.locator('#art').evaluate(x=>x.decode());
  if(route!=='home'){await p.locator('#nav-'+route).click();await p.locator('#'+route).waitFor({state:'visible'});}
  const path='g11-'+tag+'-'+route+'-'+width+'-font'+size+'.png';await p.screenshot({path,fullPage:true});screenshots.push({tag,route,width,size,path,sha256:hash(fs.readFileSync(path))});
 }
 const normal=screenshots.filter(s=>s.size===16&&s.tag==='before');if(!normal.every(s=>screenshots.find(x=>x.tag==='after'&&x.route===s.route&&x.width===s.width&&x.size===16)?.sha256===s.sha256))throw Error('Default appearance changed');
 if(network)throw Error('Network request');fs.writeFileSync('champion.html',candidate);fs.writeFileSync('g11-font-preference.json',JSON.stringify({engine:b.version(),priorSha:hash(baseline),championSha:hash(candidate),summary,rows,originalReplay,firstHeldoutFailure:{id:'relative-stack-15',width:360,size:20,focusClearance:-3},fresh,untouched,screenshots,networkRequests:network},null,2)+'\n');console.log(JSON.stringify({winner:winner.id,championSha:hash(candidate),fresh:fresh.length,untouched:untouched.length,originalReplay:originalReplay.length,normalScreenshots:normal.length,network}));
 }finally{await b.close()}})().catch(e=>{console.error(e);process.exitCode=1});
