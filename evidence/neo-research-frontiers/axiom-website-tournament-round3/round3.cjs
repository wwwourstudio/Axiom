// Author: Uncle Ted. — standalone offline G3 immutable incumbent comparison.
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),Module=require('node:module');
const {chromium}=require('playwright');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const sourcePath=process.env.G1_SOURCE||path.resolve(__dirname,'../axiom-website-tournament/site-tournament.cjs');
const priorPath=process.env.G2_CHAMPION||path.resolve(__dirname,'../axiom-website-tournament-round2/champion.html');
const original=fs.readFileSync(sourcePath,'utf8'),prior=fs.readFileSync(priorPath,'utf8');
if(hash(original)!=='f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6'||hash(prior)!=='3e6150cc9b8c40ffc1c9b4b941e03244eb8361ef3652c7fbcae4fbca626c651a')throw Error('Frozen G1 source or G2 champion mismatch');
const source=original.replace("+style+'</style>", "+style+(v.extraCSS||'')+'</style>").replace('module.exports={html,base,moves,cases};','module.exports={html,base,moves,cases,check,metrics};');
const mod=new Module(sourcePath,module);mod.filename=sourcePath;mod.paths=module.paths;mod._compile(source,sourcePath);
const {html,moves,cases,check}=mod.exports;
const g2css="body{background:#172438}\nheader{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:4px}\n@media(min-width:760px){#home h1{font-size:44px;line-height:1.06}#home .card{border-color:#4d698f}}\n@media(min-width:760px){#art{height:256px;max-height:256px;border-radius:18px;background:#111a2d}}\n#home>p.muted{color:#ffffff}\nfooter .muted{color:#ffffff}";
const champion={...moves.find(x=>x.id==='G1-08'),extraCSS:g2css};
if(html(champion,cases[0])!==prior)throw Error('G2 exact replay did not match');
const widths=[320,768,1280];
const families=[
  {
    "id": "shell",
    "criterion": "minimize worst narrow homepage shell height by responsive spacing; max width preserved",
    "css": [
      "@media(max-width:759px){.shell{padding:14px;gap:10px}}",
      "@media(max-width:759px){.shell{padding:12px;gap:10px}}",
      "@media(max-width:759px){.shell{padding:12px;gap:8px}}",
      "@media(max-width:759px){body{padding:6px}.shell{padding:14px;gap:10px}}",
      "@media(max-width:759px){body{padding:6px}.shell{padding:12px;gap:10px}}",
      "@media(max-width:759px){.shell{padding-inline:12px;gap:10px}}",
      "@media(max-width:759px){.shell{padding-block:12px;gap:10px}}",
      "@media(max-width:759px){body{padding:10px}.shell{padding:14px;gap:10px}}",
      "@media(max-width:759px){.shell{padding:14px;gap:8px}}",
      "@media(max-width:759px){.shell{padding:8px;gap:6px}}"
    ]
  },
  {
    "id": "header",
    "criterion": "minimize header height without reducing touch or text sizes",
    "css": [
      "@media(max-width:759px){header{gap:6px}nav{gap:6px}}",
      "@media(max-width:759px){header{gap:3px}nav{gap:4px}}",
      "@media(max-width:759px){nav a{padding-inline:10px}}",
      "@media(max-width:759px){nav a{padding-inline:8px}nav{gap:4px}}",
      "@media(max-width:759px){header{gap:4px}nav{gap:3px}nav a{padding-inline:8px}}",
      "@media(max-width:759px){header strong{font-size:16px}nav a{padding-inline:6px}}",
      "@media(max-width:759px){header{display:grid;gap:4px}nav{gap:4px}}",
      "@media(max-width:759px){header{gap:2px}nav a{padding-inline:7px}}",
      "@media(max-width:759px){header{gap:4px}nav{justify-content:space-between;width:100%}nav a{flex:1;justify-content:center;padding-inline:6px}}",
      "@media(max-width:759px){header{gap:2px}nav{gap:2px}nav a{min-height:38px}}"
    ]
  },
  {
    "id": "hero",
    "criterion": "minimize phone hero height while headline remains legible and desktop unchanged",
    "css": [
      "@media(max-width:759px){#home .card{padding:10px;gap:6px}}",
      "@media(max-width:759px){#home .card{padding:10px;gap:8px}}",
      "@media(max-width:759px){#home .card{padding:12px;gap:6px}}",
      "@media(max-width:759px){#home .hero{gap:10px}}",
      "@media(max-width:759px){#home .hero{gap:8px}}",
      "@media(max-width:759px){#home .hero{gap:8px}#home .card{padding:10px;gap:6px}}",
      "@media(max-width:759px){#home .card{padding:10px;gap:6px}#home h1{line-height:1.18}}",
      "@media(max-width:759px){#home .card{padding:10px;gap:6px}#home h1{font-size:25px}}",
      "@media(max-width:759px){#home .card{padding:10px;gap:6px}#home h1{font-size:26px}}",
      "@media(max-width:759px){#home .card{padding:6px;gap:3px}#home h1{font-size:20px}}"
    ]
  },
  {
    "id": "art",
    "criterion": "maximize intrinsic visible artwork while preserving phone size; G2 saturated native dimensions",
    "css": [
      "@media(min-width:760px){#art{height:248px;max-height:248px}}",
      "@media(min-width:760px){#art{height:240px;max-height:240px}}",
      "@media(min-width:760px){#art{height:252px;max-height:252px}}",
      "@media(min-width:760px){#art{border-radius:14px}}",
      "@media(min-width:760px){#art{border-radius:20px}}",
      "@media(min-width:760px){#art{border-radius:24px}}",
      "@media(min-width:760px){#art{background:#172438}}",
      "@media(min-width:760px){#art{object-position:center top}}",
      "@media(min-width:760px){#art{height:260px;max-height:260px}}",
      "@media(max-width:759px){#art{max-height:184px}}"
    ]
  },
  {
    "id": "provenance",
    "criterion": "minimize narrow provenance note height while text ≥16px and contrast no regression",
    "css": [
      "#home>p.muted{line-height:1.45}",
      "#home>p.muted{line-height:1.4}",
      "#home>p.muted{line-height:1.55}",
      "#home>p.muted{line-height:1.6}",
      "#home>p.muted{font-weight:500}",
      "#home>p.muted{font-weight:400;letter-spacing:.005em}",
      "#home>p.muted{text-wrap:balance}",
      "#home>p.muted{text-wrap:pretty}",
      "#home>p.muted{font-size:16px;line-height:1.4}",
      "#home>p.muted{font-size:15px;line-height:1.35}"
    ]
  },
  {
    "id": "footer",
    "criterion": "minimize narrow footer height without sacrificing readability or contrast",
    "css": [
      "footer .muted{line-height:1.45}",
      "footer .muted{line-height:1.4}",
      "footer .muted{line-height:1.55}",
      "footer .muted{line-height:1.6}",
      "footer .muted{font-weight:500}",
      "footer .muted{letter-spacing:.005em}",
      "footer .muted{text-wrap:balance}",
      "footer .muted{text-wrap:pretty}",
      "footer .muted{font-size:16px;line-height:1.4}",
      "footer .muted{font-size:15px;line-height:1.3}"
    ]
  }
];
const withCss=css=>({...champion,extraCSS:g2css+'\n'+css});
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

const phone=(rows,field)=>Math.max(...rows.filter(x=>x.width===320).map(x=>x[field]));
const score=(id,rows)=>{switch(id){
 case 'shell':return -phone(rows,'shellHeight');
 case 'header':return -rows.reduce((a,x)=>a+x.headerHeight,0);
 case 'hero':return -phone(rows,'heroHeight');
 case 'art':return Math.min(...rows.filter(x=>x.width>=760).map(x=>x.artSide));
 case 'provenance':return -phone(rows,'provenanceHeight');
 case 'footer':return -phone(rows,'footerHeight');
}};
function constraints(id,rows,base){
 const failed=[...new Set(rows.flatMap(r=>Object.entries(r.gates).filter(([k,v])=>!v).map(([k])=>k)))];
 if(rows.some(r=>r.artScale>1.001))failed.push('native-art');
 if(rows.some((r,i)=>r.raw.minContrast<base[i].raw.minContrast-.01))failed.push('contrast-regression');
 if(rows.some((r,i)=>r.heading<base[i].heading))failed.push('headline-size-regression');
 if(id==='art'&&phone(rows,'artSide')!==phone(base,'artSide'))failed.push('phone-art-scale');
 return [...new Set(failed)];
}
async function screenshots(p,v,prefix){
 let shots={};for(let [name,width,height] of [['desktop',1440,900],['mobile',390,844]]){await p.goto('about:blank');await p.setViewportSize({width,height});await p.setContent(html(v,cases[0]));await p.locator('#art').evaluate(x=>x.decode());let file=prefix+'-'+name+'.png';await p.screenshot({path:file,fullPage:true});shots[file]={sha256:hash(fs.readFileSync(file)),width,height,bytes:fs.statSync(file).size};}return shots;
}
async function full(p,v){let tests=[];for(let c of cases)for(let w of widths)tests.push(await check(p,v,c,w));return {tests,pass:tests.every(t=>t.failed.length===0),failed:[...new Set(tests.flatMap(t=>t.failed))],worstMobile:Math.max(...tests.filter(t=>t.width===320).map(t=>t.metrics.worstHeight)),minContrast:Math.min(...tests.map(t=>t.metrics.minContrast)),maxOverflow:Math.max(...tests.map(t=>t.metrics.maxOverflow))}}

async function run(){
 const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH||undefined,args:['--no-sandbox']});let net=0;
 const p=await b.newPage();await p.route('**/*',r=>{net++;return r.abort()});
 try{
 const baseline=await casesFor(p,champion),frozenFull=await full(p,champion);
 if(!frozenFull.pass)throw Error('G2 baseline replay failed '+JSON.stringify(frozenFull.failed));
 console.log('G2',JSON.stringify({engine:b.version(),worst:frozenFull.worstMobile,contrast:frozenFull.minContrast}));
 const before=await screenshots(p,champion,'before');
 let groups=[],picked=[];
 for(const f of families){
  const baseScore=score(f.id,baseline),rows=[];
  for(let i=0;i<f.css.length;i++){
   const css=f.css[i],tests=await casesFor(p,withCss(css)),failed=constraints(f.id,tests,baseline);
   rows.push({id:f.id+'-'+String(i+1).padStart(2,'0'),css,tests,score:score(f.id,tests),pass:!failed.length,failed});
  }
  const chosen=rows.filter(x=>x.pass&&x.score>baseScore+1e-6).sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id))[0];
  if(chosen)picked.push({family:f.id,id:chosen.id,css:chosen.css});
  groups.push({module:f.id,criterion:f.criterion,baseScore,chosen:chosen?.id||null,candidates:rows});
  console.log(f.id,chosen?.id||'retain',baseScore,chosen?.score);
 }
 const contender=withCss(picked.map(x=>x.css).join('\n'));
 const candidateFull=await full(p,contender),assembled=await casesFor(p,contender);
 const after=await screenshots(p,contender,'after');
 const extraWidths=[390,1024,1920];let extra=[];
 for(const v of [champion,contender]){let tests=[];for(const c of cases)for(const w of extraWidths)tests.push(await check(p,v,c,w));extra.push({tests,pass:tests.every(t=>!t.failed.length)});}
 const promote=!!picked.length&&candidateFull.pass&&candidateFull.worstMobile<frozenFull.worstMobile-1&&candidateFull.minContrast>=frozenFull.minContrast-.01&&candidateFull.maxOverflow<=frozenFull.maxOverflow&&net===0&&assembled.every(r=>Object.values(r.gates).every(Boolean))&&extra.every(x=>x.pass);
 const out={author:'Uncle Ted.',engine:b.version(),priorChampionSha:hash(prior),priorSourceSha:hash(original),moduleCandidates:60,moduleHomeCases:360,baseline,groups,picked,frozenFull,candidateFull,assembled,extraWidths,extra,networkRequests:net,promote,screenshots:{before,after},rule:'Both exact frozen 84-gate suites plus held-out 84-gates per challenger at other widths; reduce worst 320 route height >1px, no contrast/overflow regression, zero network.'};
 fs.writeFileSync('readout.json',JSON.stringify(out)+'\n');fs.writeFileSync('challenger.html',html(contender,cases[0]));if(promote)fs.writeFileSync('champion.html',html(contender,cases[0]));
 console.log(JSON.stringify({promote,baseline:frozenFull.worstMobile,candidate:candidateFull.worstMobile,contrast:candidateFull.minContrast,pass:candidateFull.pass,extra:extra.map(x=>x.pass),net,picked:picked.map(x=>x.id),failed:candidateFull.failed},null,2));
 }finally{await b.close()}
}
run().catch(e=>{console.error(e);process.exitCode=1});
