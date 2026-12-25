// Author: Uncle Ted. — bounded G4 same-engine standalone tournament.
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),Module=require('node:module');
const {chromium}=require('playwright-core');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const sourcePath=process.env.G1_SOURCE||path.resolve(__dirname,'../axiom-website-tournament/site-tournament.cjs');
const previousPath=process.env.G3_CHAMPION||path.resolve(__dirname,'../axiom-website-tournament-round3/champion.html');
const raw=fs.readFileSync(sourcePath,'utf8'),previous=fs.readFileSync(previousPath,'utf8');
if(hash(raw)!=='f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6'||hash(previous)!=='2871d1300cc1a5b5b80287d864bbeba9ab29a49f25a26f3774e08f1bd3258dbc')throw Error('Immutable source mismatch');
// Only extend the renderer with additional CSS and export existing gates. The
// 14 original checks are unchanged; all copy, HTML, scripts and image bytes match.
const source=raw.replace("require('playwright')","require('playwright-core')").replace("+style+'</style>", "+style+(v.extraCSS||'')+'</style>").replace('module.exports={html,base,moves,cases};','module.exports={html,base,moves,cases,check,metrics};');
const mod=new Module(sourcePath,module);mod.filename=sourcePath;mod.paths=module.paths;mod._compile(source,sourcePath);
const {html,moves,cases,check}=mod.exports;const base=moves.find(x=>x.id==='G1-08');
const extract=s=>s.match(/<style>(.*?)<\/style>/s)[1];
const first=extract(html(base,cases[0])),last=extract(previous);
if(!last.startsWith(first))throw Error('Unexpected prior CSS');
const incumbent={...base,extraCSS:last.slice(first.length)};
if(html(incumbent,cases[0])!==previous)throw Error('G3 exact reconstruction failed');
const families=[
 ['header',[
 'nav{gap:6px}','nav{gap:4px}','@media(max-width:759px){nav{gap:5px}}',
 '@media(max-width:759px){nav{gap:3px}}','@media(max-width:759px){nav a{padding-inline:6px}}',
 '@media(max-width:759px){nav a{padding-inline:8px}}','nav a[aria-current=page]{text-decoration-thickness:2px}',
 '@media(min-width:760px){header{gap:8px}}','@media(min-width:760px){nav{gap:10px}}',
 '@media(max-width:759px){header{row-gap:4px}nav{column-gap:4px}}']],
 ['hero',[
 '@media(max-width:759px){#home .hero{gap:10px}}','@media(max-width:759px){#home .hero{gap:8px}}',
 '#home h1{text-wrap:balance}','#home .card p{text-wrap:pretty}','#home .card p{line-height:1.45}',
 '#home .card p{line-height:1.4}','@media(min-width:760px){#home .hero{column-gap:16px}}',
 '@media(min-width:760px){#home .hero{grid-template-columns:1.25fr 1fr}}',
 '@media(min-width:760px){#home .hero{grid-template-columns:1.15fr 1fr}}',
 '@media(max-width:759px){#home .hero{gap:10px}#home .card p{line-height:1.45}}']],
 ['research',[
 '#research:not([hidden]){gap:10px}','#research:not([hidden]){gap:8px}',
 '#research .record{gap:6px}','#research .record{padding:10px}',
 '#research .record{gap:6px;padding:10px}','#research h2{line-height:1.15}',
 '#research .record p{line-height:1.4}','#search-result{line-height:1.4}',
 '#research .record p{text-wrap:pretty}','#research:not([hidden]){gap:10px}#research .record{gap:6px}']],
 ['quote',[
 '#quote .card{gap:6px}','#quote .card{padding:10px}','#quote .card{gap:6px;padding:10px}',
 '#quote:not([hidden]){gap:10px}','#quote .card p{line-height:1.4}',
 '#estimate{display:inline-block;min-width:6ch;font-variant-numeric:tabular-nums}',
 '#quote .card{grid-template-columns:minmax(0,1fr) auto}#quote .card>*{grid-column:1/-1}#prepare{grid-column:1}#reset{grid-column:2;justify-self:end}',
 '@media(min-width:390px){#quote .card{grid-template-columns:minmax(0,1fr) auto}#quote .card>*{grid-column:1/-1}#prepare{grid-column:1}#reset{grid-column:2;justify-self:end}}',
 '#quote .card{grid-template-columns:minmax(0,1fr) auto;gap:6px}#quote .card>*{grid-column:1/-1}#prepare{grid-column:1}#reset{grid-column:2;justify-self:end}',
 '#quote .card{grid-template-columns:minmax(0,1fr) auto}#quote .card>*{grid-column:1/-1}#prepare{grid-column:1}#reset{grid-column:2;justify-self:end}#estimate{display:inline-block;min-width:6ch;font-variant-numeric:tabular-nums}']],
 ['feedback',[
 '.status{min-height:132px}','.status{min-height:120px}','.status{min-height:108px}',
 '.status{min-height:96px}','.status{min-height:84px}','.status{min-height:72px}',
 '#evidence-status{min-height:120px}#quote-status{min-height:96px}',
 '#evidence-status{min-height:108px}#quote-status{min-height:84px}',
 '@media(min-width:760px){.status{min-height:72px}}@media(max-width:759px){.status{min-height:120px}}',
 '#evidence-status{min-height:6em}#quote-status{min-height:5em}']],
 ['footer',[
 'footer .muted{text-wrap:balance}','footer .muted{text-wrap:pretty}',
 'footer .muted{line-height:1.45}','footer .muted{line-height:1.35}',
 'footer .muted{letter-spacing:.005em}','footer{gap:6px}',
 '@media(min-width:760px){footer{text-align:center}}',
 'footer .muted{font-weight:500}','footer .muted{max-width:68ch}',
 '@media(max-width:759px){footer .muted{text-align:center}}']]
];
const variant=css=>({...incumbent,extraCSS:incumbent.extraCSS+'\n'+css});
const widths=[320,768,1280],extraWidths=[390,1024,1920];
async function measure(p,v,widths){
 const tests=[];for(const c of cases)for(const w of widths)tests.push(await check(p,v,c,w));
 return {tests,pass:tests.every(t=>!t.failed.length),failed:[...new Set(tests.flatMap(t=>t.failed))],worstMobile:Math.max(...tests.filter(t=>t.width===widths[0]).map(t=>t.metrics.worstHeight)),minContrast:Math.min(...tests.map(t=>t.metrics.minContrast)),maxOverflow:Math.max(...tests.map(t=>t.metrics.maxOverflow)),minTarget:Math.min(...tests.map(t=>t.metrics.minTarget))};
}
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
 const baseline=await measure(pages[0],incumbent,widths),baselineExtra=await measure(pages[0],incumbent,extraWidths);
 if(!baseline.pass||!baselineExtra.pass)throw Error('Incumbent no longer passes frozen gates');
 console.log('G3',JSON.stringify(compact(baseline)));
 let todo=families.flatMap(([family,cs])=>cs.map((css,i)=>({family,id:family+'-'+String(i+1).padStart(2,'0'),css}))),cursor=0,results=[];
 await Promise.all(pages.map(async p=>{for(;;){const i=cursor++;if(i>=todo.length)return;const t=todo[i],r=await measure(p,variant(t.css),widths);results[i]={...t,result:r,eligible:safe(r,baseline),score:score(r,baseline)};console.log(t.id,JSON.stringify({height:r.worstMobile,pass:r.pass,score:results[i].score}));}}));
 const picks=families.flatMap(([family])=>results.filter(t=>t.family===family&&t.eligible&&t.score>1).sort((a,b)=>a.result.worstMobile-b.result.worstMobile||b.score-a.score||a.id.localeCompare(b.id)).slice(0,1));
 const combos=[['all',picks],...picks.map(t=>['single-'+t.id,[t]]),['research-quote-feedback',picks.filter(x=>['research','quote','feedback'].includes(x.family))]];
 let composed=[];for(const [id,parts] of combos){if(!parts.length)continue;const css=parts.map(t=>t.css).join('\n'),r=await measure(pages[0],variant(css),widths),x=await measure(pages[0],variant(css),extraWidths);const eligible=safe(r,baseline)&&safe(x,baselineExtra)&&r.worstMobile<baseline.worstMobile-1;
 const entry={id,parts:parts.map(t=>t.id),css,result:r,extra:x,eligible,score:score(r,baseline)};composed.push(entry);console.log('COMPOSE',id,JSON.stringify({eligible,...compact(r),extraPass:x.pass}));}
 const winner=composed.filter(x=>x.eligible).sort((a,b)=>a.result.worstMobile-b.result.worstMobile||b.score-a.score||a.id.localeCompare(b.id))[0];
 const summary={author:'Uncle Ted.',engine:b.version(),sourceSha:hash(raw),priorSha:hash(previous),baseline:compact(baseline),baselineExtra:compact(baselineExtra),families:families.map(([id])=>({id,selected:picks.find(t=>t.family===id)?.id||null})),candidateCount:results.length,eligibleCandidates:results.filter(x=>x.eligible).length,gatePassingCandidates:results.filter(x=>x.result.pass).length,compositions:composed.map(x=>({id:x.id,parts:x.parts,eligible:x.eligible,result:compact(x.result),extra:compact(x.extra)})),winner:winner?.id||null,networkRequests:net};
 if(winner&&net===0){const v=variant(winner.css),fresh=await measure(pages[0],v,widths),extra=await measure(pages[0],v,extraWidths);if(!safe(fresh,baseline)||!safe(extra,baselineExtra)||fresh.worstMobile>=baseline.worstMobile-1)throw Error('Winner failed fresh replay');const text=html(v,cases[0]);if(text.replace(/<style>.*?<\/style>/s,'')!==previous.replace(/<style>.*?<\/style>/s,''))throw Error('Non-CSS change');
 summary.final=compact(fresh);summary.extra=compact(extra);summary.championSha=hash(text);summary.screenshots=[];for(const route of ['home','research','quote'])for(const [w,h]of [[390,844],[1440,900]]){summary.screenshots.push(await screenshot(pages[0],incumbent,route,'before',w,h),await screenshot(pages[0],v,route,'after',w,h));}
 summary.networkRequests=net;if(net!==0)throw Error('Network request');fs.writeFileSync('champion.html',text);}
 fs.writeFileSync('readout.json',JSON.stringify({baseline,baselineExtra,results,picks:picks.map(x=>x.id),composed,summary})+'\n');fs.writeFileSync('summary.json',JSON.stringify(summary,null,2)+'\n');console.log(JSON.stringify(summary));
 }finally{await b.close()}
}
run().catch(e=>{console.error(e);process.exitCode=1});
