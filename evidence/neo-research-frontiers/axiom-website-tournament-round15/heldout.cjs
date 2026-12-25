// Author: Uncle Ted. — bounded G8 same-engine standalone tournament.
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),Module=require('node:module');
const {chromium}=require('playwright-core');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const sourcePath=process.env.G1_SOURCE||path.resolve(__dirname,'../axiom-website-tournament/site-tournament.cjs');
const previousPath=process.env.G14_CHAMPION||path.resolve(__dirname,'../axiom-website-tournament-round12/champion.html');
const raw=fs.readFileSync(sourcePath,'utf8'),previous=fs.readFileSync(previousPath,'utf8');
if(hash(raw)!=='f59af7e258b9d3f2f86bff4f58f249ee7bd6e27b6106b75d2834a87ead244ea6'||hash(previous)!=='5b659b8d812962698b37f27583d04905a6d05dce4f0a13a6a477d3b777163576')throw Error('Immutable source mismatch');
// Only extend the renderer with additional CSS and export existing gates. The
// 14 original checks are unchanged; all copy, HTML and image bytes match; candidate has exact intentional stable-search script patch.
const {applySearchFix}=require("./stable-search-fix.cjs");
const source=raw.replace("require('playwright')","require('playwright-core')").replace("+style+'</style>", "+style+(v.extraCSS||'')+'</style>").replace('module.exports={html,base,moves,cases};','module.exports={html,base,moves,cases,check,metrics};').replace('function html(v,c){','function originalHTML(v,c){').replace('async function metrics(p){','function html(v,c){const output=originalHTML(v,c);return v.stableSearch?('+applySearchFix.toString()+')(output):output;}\nasync function metrics(p){');
const mod=new Module(sourcePath,module);mod.filename=sourcePath;mod.paths=module.paths;mod._compile(source,sourcePath);
const {html,moves,cases,check}=mod.exports;const base=moves.find(x=>x.id==='G1-08');
const extract=s=>s.match(/<style>(.*?)<\/style>/s)[1];
const first=extract(html(base,cases[0])),last=extract(previous);
if(!last.startsWith(first))throw Error('Unexpected prior CSS');
const incumbent={...base,extraCSS:last.slice(first.length)};
if(html(incumbent,cases[0])!==previous)throw Error('G10 exact reconstruction failed');
const champion=fs.readFileSync('champion.html','utf8'),newCss=extract(champion);
if(!newCss.startsWith(first))throw Error('Winner CSS mismatch');
const candidate={...base,extraCSS:newCss.slice(first.length),stableSearch:true};
if(html(candidate,cases[0])!==champion)throw Error('Winner byte replay mismatch');
const freshCases=[
 {name:'independent-new-sentences',title:'Independently reviewed boundary evidence with a much longer descriptive title for a hypothetical mathematical research note',source:'Fictional record only. The independent notebook contains an intentionally extended reference label and no validated experiment or proof.'},
 {name:'adversarial-long-identifier',title:'Provenance preservation with a held-out identifier fixture',source:'Fictional-ID-'+('0123456789abcdef'.repeat(11))}
];
(async()=>{const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox','--disable-dev-shm-usage']});const p=await b.newPage();let net=0;await p.route('**/*',r=>{net++;return r.abort()});
try{let rows=[];for(const c of freshCases)for(const w of [320,390,1024]){const a=await check(p,incumbent,c,w),v=await check(p,candidate,c,w);rows.push({case:c.name,width:w,baseline:a,candidate:v});}
const pass=rows.every(r=>r.baseline.failed.length===0&&r.candidate.failed.length===0&&r.candidate.metrics.maxOverflow<=r.baseline.metrics.maxOverflow&&r.candidate.metrics.minContrast>=r.baseline.metrics.minContrast-.01&&r.candidate.metrics.minTarget>=r.baseline.metrics.minTarget&&r.candidate.metrics.worstHeight<=r.baseline.metrics.worstHeight)&&net===0;
const report={engine:b.version(),priorSha:hash(previous),candidateSha:hash(champion),rows,pass,networkRequests:net};fs.writeFileSync('heldout-content.json',JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify({pass,rows:rows.map(r=>[r.case,r.width,r.baseline.metrics.worstHeight,r.candidate.metrics.worstHeight,r.baseline.failed,r.candidate.failed]),network:net}));if(!pass)process.exitCode=1
}finally{await b.close()}})().catch(e=>{console.error(e);process.exitCode=1});
