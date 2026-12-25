// Author: Uncle Ted. Original G14 test functions are preserved; only source
// selection/renderer and obsolete byte-equality gate adapt to deliberate script-only fix.
const fs=require('fs'),assert=require('node:assert/strict'),{applySearchFix}=require('./stable-search-fix.cjs');
const sha13='0650669c451ea64bbc8320d6143159348e8ba3336a9b6abf4521cea60883fc1b',sha14='5b659b8d812962698b37f27583d04905a6d05dce4f0a13a6a477d3b777163576';
const old=fs.readFileSync('g14-pinned-exact.html','utf8'),candidate=fs.readFileSync('champion.html','utf8');assert.equal(require('crypto').createHash('sha256').update(old).digest('hex'),sha14);assert.equal(candidate,applySearchFix(old));assert.equal(old.replace(/<script>.*?<\/script>/s,''),candidate.replace(/<script>.*?<\/script>/s,''));
function once(s,a,b){if(s.split(a).length!==2)throw Error('expected one source selector: '+a);return s.replace(a,b)}
for(const name of ['original-frozen','heldout','tablet-holdout','mobile-holdout','font-regression','spacing-holdout','g10-regression','layout-audit','interaction-audit','open-state','default-screenshot-identity','fast-focus','short-viewport-focus','interaction-inventory','reverse-focus-probe']){
 let s=fs.readFileSync('inherited/'+name+'.cjs','utf8');
 s=s.replaceAll('g13-pinned-exact.html','g14-pinned-exact.html').replaceAll('G13_CHAMPION','G14_CHAMPION').replaceAll(sha13,sha14);
 // Update pair labels only, not gate logic.
 s=s.replaceAll("'G14'","'G15'").replaceAll("'G13'","'G14'");
 if(['original-frozen','heldout','tablet-holdout','mobile-holdout'].includes(name)){
  s=once(s,'const source=raw.replace','const {applySearchFix}=require("./stable-search-fix.cjs");\nconst source=raw.replace');
  s=once(s,".replace('module.exports={html,base,moves,cases};','module.exports={html,base,moves,cases,check,metrics};');", ".replace('module.exports={html,base,moves,cases};','module.exports={html,base,moves,cases,check,metrics};').replace('function html(v,c){','function originalHTML(v,c){').replace('async function metrics(p){','function html(v,c){const output=originalHTML(v,c);return v.stableSearch?('+applySearchFix.toString()+')(output):output;}\\nasync function metrics(p){');");
  s=once(s,'const candidate={...base,extraCSS:newCss.slice(first.length)};','const candidate={...base,extraCSS:newCss.slice(first.length),stableSearch:true};');
  s=s.replace('all copy, HTML, scripts and image bytes match.','all copy, HTML and image bytes match; candidate has exact intentional stable-search script patch.');
 }
 if(name==='font-regression'){
  s=once(s,"const font=","const {applySearchFix}=require('./stable-search-fix.cjs');\nconst font=");
  s=once(s,'await p.setContent(markup(css));','await p.setContent(id==="G15"?applySearchFix(markup(css)):markup(css));');
  s=once(s,"if(candidate.replace(/<style>.*?<\\/style>/s,'')!==baseline.replace(/<style>.*?<\\/style>/s,''))throw Error('Non CSS changed');","if(candidate!==applySearchFix(baseline))throw Error('Unexpected functional diff');");
 }
 if(name==='g10-regression'){
  s=once(s,"const baseline=","const {applySearchFix}=require('./stable-search-fix.cjs');\nconst baseline=");
  s=once(s,"const variants=[['G10',''],['G14',css]];","if(candidate!==applySearchFix(baseline))throw Error('Unexpected functional diff');const variants=[['G14',''],['G15',css]];");
  s=once(s,'await p.setContent(markup(css));','await p.setContent(id==="G15"?applySearchFix(markup(css)):markup(css));');
  s=once(s,"rows.filter(r=>r.id==='G10'),candidateRows=rows.filter(r=>r.id==='G14')","rows.filter(r=>r.id==='G14'),candidateRows=rows.filter(r=>r.id==='G15')");
 }
 if(name==='spacing-holdout'){
  s=once(s,"const prior=","const {applySearchFix}=require('./stable-search-fix.cjs');\nconst prior=");
  s=once(s,"if(prior.replace(/<style>.*?<\\/style>/s,'')!==candidate.replace(/<style>.*?<\\/style>/s,''))throw Error('Non CSS changed');","if(candidate!==applySearchFix(prior))throw Error('Unexpected functional diff');");
 }
 if(name==='short-viewport-focus'){
  s=once(s,"const before=","const {applySearchFix}=require('./stable-search-fix.cjs');\nconst before=");
  s=once(s,"before.replace('</style>','html{scroll-padding-block:5px}</style>')!==after","applySearchFix(before)!==after");
 }
 if(name==='interaction-inventory')s=once(s,"fs.readFileSync('g14-pinned-exact.html','utf8')","fs.readFileSync(process.env.CANDIDATE||'g14-pinned-exact.html','utf8')");
 fs.writeFileSync(name+'.cjs',s);
}
