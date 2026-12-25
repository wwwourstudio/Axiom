// Author: Uncle Ted. — bounded G7 same-engine standalone tournament.
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),Module=require('node:module');
const {chromium}=require('playwright-core');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const sourcePath=process.env.G1_SOURCE||path.resolve(__dirname,'../axiom-website-tournament/site-tournament.cjs');
const previousPath=process.env.G6_CHAMPION||path.resolve(__dirname,'../axiom-website-tournament-round6/champion.html');
const raw=fs.readFileSync(sourcePath,'utf8'),previous=fs.readFileSync(previousPath,'utf8');
if(hash(raw)!=='f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6'||hash(previous)!=='92e177bfd8aabac46426b072e7144f0f6216d3be86a0ebbe8d164f0ee00f18db')throw Error('Immutable source mismatch');
// Only extend the renderer with additional CSS and export existing gates. The
// 14 original checks are unchanged; all copy, HTML, scripts and image bytes match.
const source=raw.replace("require('playwright')","require('playwright-core')").replace("+style+'</style>", "+style+(v.extraCSS||'')+'</style>").replace('module.exports={html,base,moves,cases};','module.exports={html,base,moves,cases,check,metrics};');
const mod=new Module(sourcePath,module);mod.filename=sourcePath;mod.paths=module.paths;mod._compile(source,sourcePath);
const {html,moves,cases,check}=mod.exports;const base=moves.find(x=>x.id==='G1-08');
const extract=s=>s.match(/<style>(.*?)<\/style>/s)[1];
const first=extract(html(base,cases[0])),last=extract(previous);
if(!last.startsWith(first))throw Error('Unexpected prior CSS');
const incumbent={...base,extraCSS:last.slice(first.length)};
if(html(incumbent,cases[0])!==previous)throw Error('G6 exact reconstruction failed');
// G7 prioritizes desktop interaction grouping, not additional compression.
const wide=x=>'@media(min-width:900px){'+x+'}';
const families=[
 ['header',[8,9,10,11,12,13,14,15,16,17].map(g=>wide('nav{gap:'+g+'px}'))],
 ['hero',[[256,'center'],[256,'end'],[264,'center'],[264,'end'],[272,'center'],[272,'end'],[280,'center'],[280,'end'],[288,'center'],[288,'end']].map(([w,j])=>wide('#art{width:min(100%,'+w+'px);justify-self:'+j+';border-radius:0}'))],
 ['research',[['1/-1','stretch'],['1/-1','start'],['1/3','stretch'],['1/3','start'],['2/-1','stretch'],['2/-1','start'],['1/-1','stretch',12],['1/-1','stretch',14],['1/-1','stretch',16],['1/-1','stretch',18]].map(([col,j,p])=>wide('#research:has(.record[hidden]) .record:not([hidden]){grid-column:'+col+';justify-self:'+j+(p?';padding-inline:'+p+'px':'')+'}'))],
 ['quote',[[12,'start',96],[14,'start',96],[16,'start',96],[18,'start',96],[20,'start',96],[12,'center',96],[12,'start',112],[14,'start',112],[16,'start',112],[18,'start',112]].map(([gap,j,w])=>wide('#quote .card{grid-template-columns:max-content max-content minmax(0,1fr);column-gap:'+gap+'px}#quote .card>p:nth-of-type(2){grid-column:1/3;grid-row:3}#quote .card>.consent{grid-column:3;grid-row:3;justify-self:start}#units{justify-self:'+j+';width:'+w+'px}#reset{justify-self:start}'))]
];
// Feedback and footer already meet reserve/visibility and spacing; retain as-is.
const variant=css=>({...incumbent,extraCSS:incumbent.extraCSS+'\n'+css});
const widths=[320,768,1280],extraWidths=[390,1024,1920];
async function measure(p,v,widths){
 const tests=[];for(const c of cases)for(const w of widths)tests.push(await check(p,v,c,w));
 return {tests,pass:tests.every(t=>!t.failed.length),failed:[...new Set(tests.flatMap(t=>t.failed))],worstMobile:Math.max(...tests.filter(t=>t.width===widths[0]).map(t=>t.metrics.worstHeight)),minContrast:Math.min(...tests.map(t=>t.metrics.minContrast)),maxOverflow:Math.max(...tests.map(t=>t.metrics.maxOverflow)),minTarget:Math.min(...tests.map(t=>t.metrics.minTarget))};
}
async function quality(p,v,width=1280){
 await p.goto('about:blank');await p.setViewportSize({width,height:960});await p.setContent(html(v,cases[0]));await p.locator('#art').evaluate(x=>x.decode());
 const home=await p.evaluate(()=>{const a=document.querySelector('#art'),r=a.getBoundingClientRect(),n=[...document.querySelectorAll('nav a')].map(e=>e.getBoundingClientRect());const gap=Math.min(...n.slice(1).map((x,i)=>x.left-n[i].right));return {header:Math.min(12,gap),hero:-Math.max(0,r.width-Math.min(r.width,r.height)),gap,artWidth:r.width,artHeight:r.height,artFit:getComputedStyle(a).objectFit,artRadius:parseFloat(getComputedStyle(a).borderTopLeftRadius)};});
 await p.locator('#nav-research').click();await p.locator('#research').waitFor({state:'visible'});await p.locator('#search').fill('geometry');
 const research=await p.evaluate(()=>{const a=document.querySelector('[data-key=geometry]').getBoundingClientRect(),r=document.querySelector('#research').getBoundingClientRect();return {research:100*a.width/r.width,filteredWidth:a.width,sectionWidth:r.width,filteredLeft:a.left-r.left};});
 await p.locator('#nav-quote').click();await p.locator('#quote').waitFor({state:'visible'});
 const quote=await p.evaluate(()=>{const r=s=>document.querySelector(s).getBoundingClientRect(),gap=(a,b)=>Math.hypot(Math.max(0,b.left-a.right,a.left-b.right),Math.max(0,b.top-a.bottom,a.top-b.bottom));const labelGap=gap(r('label[for=units]'),r('#units')),actionGap=gap(r('#prepare'),r('#reset'));return {quote:-Math.max(0,labelGap-12)-Math.max(0,actionGap-12),labelGap,actionGap};});
 return {...home,...research,...quote,width};
}
const keys=['header','hero','research','quote'];
const qSafe=(a,b)=>keys.every(k=>a[k]>=b[k]-.1)&&a.artFit==='contain'&&(a.artRadius<=-a.hero/2+.01);
const qGain=(a,b)=>keys.reduce((n,k)=>n+(a[k]-b[k]),0);
const compact=x=>({pass:x.pass,failed:x.failed,worstMobile:x.worstMobile,minContrast:x.minContrast,maxOverflow:x.maxOverflow,minTarget:x.minTarget});
const safe=(x,b)=>x.pass&&x.minContrast>=b.minContrast-.01&&x.maxOverflow<=b.maxOverflow&&x.minTarget>=b.minTarget&&x.tests.every((t,i)=>['home','research','quote'].every(k=>t.metrics[k].height<=b.tests[i].metrics[k].height+1));
const score=(x,b)=>b.tests.reduce((s,t,i)=>s+['home','research','quote'].reduce((n,k)=>n+t.metrics[k].height-x.tests[i].metrics[k].height,0),0);
async function screenshot(p,v,route,tag,width,height){
 await p.goto('about:blank');await p.setViewportSize({width,height});await p.setContent(html(v,cases[0]));await p.locator('#art').evaluate(x=>x.decode());
 if(route!=='home'){await p.locator('#nav-'+route).click();await p.locator('#'+route).waitFor({state:'visible'});}
 const file=tag+'-'+route+'-'+width+'.png';await p.screenshot({path:file,fullPage:true});return {path:file,sha256:hash(fs.readFileSync(file)),bytes:fs.statSync(file).size};
}
async function run(){
 const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox','--disable-dev-shm-usage']});let net=0;
 const pages=[];for(let i=0;i<3;i++){let p=await b.newPage();await p.route('**/*',r=>{net++;return r.abort()});pages.push(p);}
 try{
 const baseline=await measure(pages[0],incumbent,widths),baselineExtra=await measure(pages[0],incumbent,extraWidths),baselineQuality=await quality(pages[0],incumbent);
 if(!baseline.pass||!baselineExtra.pass)throw Error('Incumbent no longer passes frozen gates');
 console.log('G6',JSON.stringify(compact(baseline)));
 let todo=families.flatMap(([family,cs])=>cs.map((css,i)=>({family,id:family+'-'+String(i+1).padStart(2,'0'),css}))),cursor=0,results=[];
 await Promise.all(pages.map(async p=>{for(;;){const i=cursor++;if(i>=todo.length)return;const t=todo[i],r=await measure(p,variant(t.css),widths),q=await quality(p,variant(t.css));results[i]={...t,result:r,quality:q,eligible:safe(r,baseline)&&qSafe(q,baselineQuality),score:q[t.family]-baselineQuality[t.family]};console.log(t.id,JSON.stringify({height:r.worstMobile,pass:r.pass,score:results[i].score}));}}));
 const picks=families.flatMap(([family])=>results.filter(t=>t.family===family&&t.eligible&&t.score>.1).sort((a,b)=>b.score-a.score||a.result.worstMobile-b.result.worstMobile||a.id.localeCompare(b.id)).slice(0,1));
 const combos=[['all',picks],...picks.map(t=>['single-'+t.id,[t]]),['research-quote',picks.filter(x=>['research','quote'].includes(x.family))]];
 let composed=[];for(const [id,parts] of combos){if(!parts.length)continue;const css=parts.map(t=>t.css).join('\n'),r=await measure(pages[0],variant(css),widths),x=await measure(pages[0],variant(css),extraWidths),q=await quality(pages[0],variant(css));const eligible=safe(r,baseline)&&safe(x,baselineExtra)&&qSafe(q,baselineQuality)&&qGain(q,baselineQuality)>.1;
 const entry={id,parts:parts.map(t=>t.id),css,result:r,extra:x,quality:q,eligible,score:qGain(q,baselineQuality)};composed.push(entry);console.log('COMPOSE',id,JSON.stringify({eligible,...compact(r),extraPass:x.pass}));}
 const winner=composed.filter(x=>x.eligible).sort((a,b)=>b.score-a.score||a.result.worstMobile-b.result.worstMobile||a.id.localeCompare(b.id))[0];
 const summary={baselineQuality,author:'Uncle Ted.',engine:b.version(),sourceSha:hash(raw),priorSha:hash(previous),baseline:compact(baseline),baselineExtra:compact(baselineExtra),families:families.map(([id])=>({id,selected:picks.find(t=>t.family===id)?.id||null})),candidateCount:results.length,eligibleCandidates:results.filter(x=>x.eligible).length,gatePassingCandidates:results.filter(x=>x.result.pass).length,compositions:composed.map(x=>({id:x.id,parts:x.parts,eligible:x.eligible,result:compact(x.result),extra:compact(x.extra),quality:x.quality,score:x.score})),winner:winner?.id||null,networkRequests:net};
 if(winner&&net===0){const v=variant(winner.css),fresh=await measure(pages[0],v,widths),extra=await measure(pages[0],v,extraWidths),q=await quality(pages[0],v);if(!safe(fresh,baseline)||!safe(extra,baselineExtra)||!qSafe(q,baselineQuality)||qGain(q,baselineQuality)<=.1)throw Error('Winner failed fresh replay');const text=html(v,cases[0]);if(text.replace(/<style>.*?<\/style>/s,'')!==previous.replace(/<style>.*?<\/style>/s,''))throw Error('Non-CSS change');
 summary.finalQuality=q;summary.final=compact(fresh);summary.extra=compact(extra);summary.championSha=hash(text);summary.screenshots=[];for(const route of ['home','research','quote'])for(const [w,h]of [[390,844],[1440,900]]){summary.screenshots.push(await screenshot(pages[0],incumbent,route,'before',w,h),await screenshot(pages[0],v,route,'after',w,h));}
 summary.networkRequests=net;if(net!==0)throw Error('Network request');fs.writeFileSync('champion.html',text);}
 fs.writeFileSync('readout.json',JSON.stringify({baseline,baselineExtra,baselineQuality,results,picks:picks.map(x=>x.id),composed,summary})+'\n');fs.writeFileSync('summary.json',JSON.stringify(summary,null,2)+'\n');console.log(JSON.stringify(summary));
 }finally{await b.close()}
}
run().catch(e=>{console.error(e);process.exitCode=1});
