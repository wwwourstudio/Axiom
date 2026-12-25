// Uncle Ted. — offline generation 2; fixed G1 test harness and immutable incumbent.
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),Module=require('node:module');
const {chromium}=require('playwright');
const sourcePath=process.env.PRIOR_SOURCE||path.resolve(__dirname,'../axiom-website-tournament/site-tournament.cjs');
const priorChampion=process.env.PRIOR_CHAMPION||path.resolve(__dirname,'../axiom-website-tournament/champion.html');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const original=fs.readFileSync(sourcePath,'utf8'),originalHTML=fs.readFileSync(priorChampion,'utf8');
if(hash(original)!=='f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6'||hash(originalHTML)!=='04ace6642f154f3e7217a1bb55dd41b3ab9d9e8c72e9606a8048043ab9b69b8b')throw Error('Frozen incumbent or engine hash mismatch');
const source=original.replace("+style+'</style>", "+style+(v.extraCSS||'')+'</style>").replace('module.exports={html,base,moves,cases};','module.exports={html,base,moves,cases,check,metrics};');
if(source===original||!source.includes('v.extraCSS')||!source.includes('cases,check,metrics'))throw Error('Exact extension anchor missing');
const m=new Module(sourcePath,module);m.filename=sourcePath;m.paths=module.paths;m._compile(source,sourcePath);
const {html,moves,cases,check}=m.exports;
const champion=moves.find(x=>x.id==='G1-08');if(html(champion,cases[0])!==originalHTML)throw Error('Incumbent render altered');
const widths=[320,768,1280];
// Each rule changes one module only; all 10 distinct candidates retain content and script.
const families=[
 {id:'shell',desc:'Page frame / backdrop',score:'minimize body-v-shell luminance gap while preserving current content width; visual-coherence proxy, not beauty',candidates:[
  'body{background:#101a2b}','body{background:#172438}','body{background:#0a1322}','body{background:#24324a}','body{background:#30425d}',
  'body{background:#111e33}','body{background:#1b2b42}','body{background:#202f45}','body{background:#172438}.shell{border-radius:24px}','body{background:#141f32}']},
 {id:'header',desc:'Brand & three-route navigation',score:'minimize sum of header heights across 6 viewport/content cases',candidates:[
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:8px}',
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:4px}',
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:6px}header strong{letter-spacing:.12em}',
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:4px}header strong{font-size:18px;letter-spacing:.1em}',
  'header{gap:4px}nav{gap:6px}',
  'header{gap:5px}nav{gap:4px}',
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:4px}nav a{padding-inline:8px}',
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:4px}nav a{padding-inline:10px;border-radius:22px}',
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:4px}nav a{background:#263b59;color:#eef6ff}',
  'header{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:4px}nav a{min-height:28px}']},
 {id:'hero',desc:'Home hero headline, description and CTA',score:'maximize desktop headline-to-body scale with no increase of phone hero card height',candidates:[
  '@media(min-width:760px){#home h1{font-size:30px;line-height:1.12}}',
  '@media(min-width:760px){#home h1{font-size:34px;line-height:1.12}}',
  '@media(min-width:760px){#home h1{font-size:36px;line-height:1.12}}',
  '@media(min-width:760px){#home h1{font-size:38px;line-height:1.12}}',
  '@media(min-width:760px){#home h1{font-size:40px;line-height:1.1}#home .card{border-color:#4d698f}}',
  '@media(min-width:760px){#home h1{font-size:42px;line-height:1.08}#home .card{border-color:#4d698f}}',
  '@media(min-width:760px){#home h1{font-size:44px;line-height:1.06}#home .card{border-color:#4d698f}}',
  '@media(min-width:760px){#home h1{font-size:32px;line-height:1.1}}#home .card{border-radius:22px}',
  '@media(min-width:760px){#home h1{font-size:36px;line-height:1.1}}#home .card{gap:6px}',
  '#home h1{font-size:20px}#home .card{gap:4px}']},
 {id:'art',desc:'Existing generated Metal diffusion image frame',score:'maximize desktop intrinsic artwork area without enlarging phone image or exceeding native dimensions',candidates:[
  '@media(min-width:760px){#art{height:216px;max-height:216px}}',
  '@media(min-width:760px){#art{height:224px;max-height:224px}}',
  '@media(min-width:760px){#art{height:232px;max-height:232px}}',
  '@media(min-width:760px){#art{height:240px;max-height:240px}}',
  '@media(min-width:760px){#art{height:248px;max-height:248px}}',
  '@media(min-width:760px){#art{height:256px;max-height:256px;border-radius:18px;background:#111a2d}}',
  '@media(min-width:760px){#art{height:256px;max-height:256px;border-radius:24px;background:#101a2b}}',
  '@media(min-width:760px){#art{height:280px;max-height:280px}}',
  '@media(min-width:760px){#art{height:240px;max-height:240px;object-position:50% 50%}}',
  '#art{max-height:180px}']},
 {id:'provenance',desc:'Homepage generated-art provenance note',score:'maximize foreground-v-shell contrast while preserving text and current phone note height',candidates:[
  '#home>p.muted{color:#c6d7ec}','#home>p.muted{color:#cedff3}','#home>p.muted{color:#d6e6fa}','#home>p.muted{color:#deecff}',
  '#home>p.muted{color:#e7effa}','#home>p.muted{color:#eef6ff}','#home>p.muted{color:#f5f8ff}','#home>p.muted{color:#ffffff}',
  '#home>p.muted{color:#c6d7ec;letter-spacing:.01em}','#home>p.muted{color:#7d8797}']},
 {id:'footer',desc:'Truthful no-orders footer',score:'maximize foreground-v-shell contrast while preserving text and current phone footer height',candidates:[
  'footer .muted{color:#c6d7ec}','footer .muted{color:#cedff3}','footer .muted{color:#d6e6fa}','footer .muted{color:#deecff}',
  'footer .muted{color:#e7effa}','footer .muted{color:#eef6ff}','footer .muted{color:#f5f8ff}','footer .muted{color:#ffffff}',
  'footer .muted{color:#c6d7ec;letter-spacing:.01em}','footer .muted{color:#7d8797}']}
];
async function homeTest(p,v,c,w){
 await p.goto('about:blank');await p.setViewportSize({width:w,height:960});await p.setContent(html(v,c));await p.locator('#art').evaluate(x=>x.decode());
 await p.keyboard.press('Tab');
 return p.evaluate(()=>{
 const $=s=>document.querySelector(s);const shell=$('.shell'),base=getComputedStyle(shell),header=$('header'),hero=$('#home .card'),art=$('#art'),provenance=$('#home>p.muted'),footer=$('footer'),h1=$('#home h1');
 const rgb=s=>s.match(/[\d.]+/g).slice(0,3).map(Number);const lum=c=>c.map(x=>{let y=x/255;return y<=.04045?y/12.92:((y+.055)/1.055)**2.4}).reduce((a,x,i)=>a+x*[.2126,.7152,.0722][i],0);
 const L=s=>lum(rgb(s));const contrast=(a,b)=>(Math.max(L(a),L(b))+.05)/(Math.min(L(a),L(b))+.05);
 const visible=e=>!!(e.offsetWidth||e.offsetHeight||e.getClientRects().length);
 const rect=e=>e.getBoundingClientRect();
 const controls=[...document.querySelectorAll('a,button')].filter(visible);
 const texts=[...document.querySelectorAll('header strong,#home h1,#home p,footer p')].filter(visible);
 const maxOverflow=Math.max(0,document.documentElement.scrollWidth-innerWidth,...[shell,header,hero,provenance,footer,...texts].map(e=>e.scrollWidth-e.clientWidth));
 const minContrast=Math.min(...texts.map(e=>contrast(getComputedStyle(e).color,base.backgroundColor)),...controls.map(e=>contrast(getComputedStyle(e).color,getComputedStyle(e).backgroundColor)));
 const minTarget=Math.min(...controls.map(e=>Math.min(rect(e).width,rect(e).height)));
 const r=rect(art),scale=Math.min(r.width/art.naturalWidth,r.height/art.naturalHeight),imageSide=Math.min(r.width,r.height); // square original, object-fit contain
 const focus=getComputedStyle(document.activeElement);
 return {width:innerWidth,shellHeight:rect(shell).height,shellGap:Math.abs(L(getComputedStyle(document.body).backgroundColor)-L(base.backgroundColor)),headerHeight:rect(header).height,heroHeight:rect(hero).height,heading:parseFloat(getComputedStyle(h1).fontSize),artSide:imageSide,artScale:scale,provenanceHeight:rect(provenance).height,provenanceContrast:contrast(getComputedStyle(provenance).color,base.backgroundColor),footerHeight:rect(footer).height,footerContrast:contrast(getComputedStyle(footer.querySelector('p')).color,base.backgroundColor),gates:{overflow:maxOverflow<=1,contrast:minContrast>=4.5,target:minTarget>=44,reading:parseFloat(base.fontSize)>=16&&parseFloat(getComputedStyle(provenance).fontSize)>=16&&parseFloat(getComputedStyle(footer.querySelector('p')).fontSize)>=16,keyboard:document.activeElement.id==='nav-home'&&focus.outlineStyle!=='none'&&parseFloat(focus.outlineWidth)>=2,image:art.naturalWidth===256&&art.naturalHeight===256&&!!art.alt,content:!!$('#home-open')&&$('#home').hidden===false&&$('#research').hidden===true&&$('#quote').hidden===true},raw:{maxOverflow,minContrast,minTarget}};
 });
}
const casesFor=async(p,v)=>{let rows=[];for(let c of cases)for(let w of widths){let x=await homeTest(p,v,c,w);rows.push({case:c.name,...x})}return rows};
const score=(family,rows)=>{let desk=rows.filter(x=>x.width>=760);switch(family){
case 'shell':return -Math.max(...rows.map(x=>x.shellGap));
case 'header':return -rows.reduce((s,x)=>s+x.headerHeight,0);
case 'hero':return Math.min(...desk.map(x=>x.heading));
case 'art':return Math.min(...desk.map(x=>x.artSide));
case 'provenance':return Math.min(...rows.map(x=>x.provenanceContrast));
case 'footer':return Math.min(...rows.map(x=>x.footerContrast));
}};
const phone=(rows,field)=>Math.max(...rows.filter(x=>x.width===320).map(x=>x[field]));
function moduleConstraints(id,rows,baseline){
 const fail=[...new Set(rows.flatMap(r=>Object.entries(r.gates).filter(([k,v])=>!v).map(([k])=>k)))];
 if(id==='hero'&&phone(rows,'heroHeight')>phone(baseline,'heroHeight')+1)fail.push('phoneHeroHeight');
 if(id==='art'&&(phone(rows,'artSide')>phone(baseline,'artSide')+1||rows.some(r=>r.artScale>1.001)))fail.push('artNativeSize');
 if(id==='provenance'&&phone(rows,'provenanceHeight')>phone(baseline,'provenanceHeight')+1)fail.push('phoneProvenanceHeight');
 if(id==='footer'&&phone(rows,'footerHeight')>phone(baseline,'footerHeight')+1)fail.push('phoneFooterHeight');
 if(rows.some(r=>r.raw.minContrast<Math.min(...baseline.map(b=>b.raw.minContrast))-.01))fail.push('contrastRegression');
 return [...new Set(fail)];
}
async function screenshots(p,v,prefix){
 let shots={};for(let [name,width,height] of [['desktop',1440,900],['mobile',390,844]]){await p.goto('about:blank');await p.setViewportSize({width,height});await p.setContent(html(v,cases[0]));await p.locator('#art').evaluate(x=>x.decode());let file=prefix+'-'+name+'.png';await p.screenshot({path:file,fullPage:true});shots[file]={sha256:hash(fs.readFileSync(file)),width,height,bytes:fs.statSync(file).size};}return shots;
}
async function full(p,v){let tests=[];for(let c of cases)for(let w of widths)tests.push(await check(p,v,c,w));return {tests,pass:tests.every(t=>t.failed.length===0),failed:[...new Set(tests.flatMap(t=>t.failed))],worstMobile:Math.max(...tests.filter(t=>t.width===320).map(t=>t.metrics.worstHeight)),minContrast:Math.min(...tests.map(t=>t.metrics.minContrast)),maxOverflow:Math.max(...tests.map(t=>t.metrics.maxOverflow))}}
async function run(){
 const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH||undefined});let net=0;const p=await b.newPage();await p.route('**/*',r=>{net++;return r.abort()});
 try{
  let baseline=await casesFor(p,champion);let frozenFull=await full(p,champion);let before=await screenshots(p,champion,'before');if(!frozenFull.pass)throw Error('Incumbent fixed regression failed');
  let groups=[],picked=[];
  for(let f of families){
   let baseScore=score(f.id,baseline),rows=[];
   for(let i=0;i<f.candidates.length;i++){
    const css=f.candidates[i],tests=await casesFor(p,{...champion,extraCSS:css}),failed=moduleConstraints(f.id,tests,baseline);
    rows.push({id:f.id+'-'+String(i+1).padStart(2,'0'),css,tests,score:score(f.id,tests),failed,pass:!failed.length});
   }
   let chosen=rows.filter(r=>r.pass&&r.score>baseScore+1e-6).sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id))[0]||null;
   if(chosen)picked.push({family:f.id,id:chosen.id,css:chosen.css});
   groups.push({module:f.id,description:f.desc,objective:f.score,baseScore,chosen:chosen?.id||null,candidates:rows});console.log(f.id,chosen?.id||'retain',baseScore,chosen?.score);
  }
  let css=picked.map(x=>x.css).join('\n'),challenger={...champion,id:'G2-assembled',name:'Composed module refinement',extraCSS:css};
  let candidateFull=await full(p,challenger),after=await screenshots(p,challenger,'after');
  let assembledHome=await casesFor(p,challenger);
  // Predeclared whole-site guard: all fixed gates, no worse max mobile height, no lower minimum contrast, zero network. 
  // Existing objective also requires a strict reduction in previous worst mobile route height.
  let promote=!!picked.length&&candidateFull.pass&&candidateFull.worstMobile<frozenFull.worstMobile-1&&candidateFull.minContrast>=frozenFull.minContrast-.01&&candidateFull.maxOverflow<=frozenFull.maxOverflow&&net===0&&assembledHome.every(r=>Object.values(r.gates).every(Boolean));
  let out={author:'Uncle Ted.',engine:b.version(),priorChampionSha:hash(originalHTML),priorSourceSha:hash(original),moduleCandidates:60,moduleHomeCases:360,incumbentHome:baseline,groups,picked,frozenFull,candidateFull,assembledHome,networkRequests:net,promote,screenshots:{before,after},rule:'Strict previous worst-phone route improvement and no regression all fixed suite, then only keep exact tested candidate; else keep prior.'};
  fs.writeFileSync('readout.json',JSON.stringify(out)+'\n');fs.writeFileSync('challenger.html',html(challenger,cases[0]));if(promote)fs.writeFileSync('champion.html',html(challenger,cases[0]));
  console.log(JSON.stringify({promote,picked:picked.map(r=>r.id),frozen:{pass:frozenFull.pass,height:frozenFull.worstMobile,contrast:frozenFull.minContrast},candidate:{pass:candidateFull.pass,height:candidateFull.worstMobile,contrast:candidateFull.minContrast,fail:candidateFull.failed},net},null,2));
 }finally{await b.close()}
}
run().catch(e=>{console.error(e);process.exitCode=1});

