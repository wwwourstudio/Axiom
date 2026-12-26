const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path');
const {chromium}=require(process.env.AXIOM_PLAYWRIGHT || 'playwright');
(async()=>{
const browser=await chromium.launch({headless:true,executablePath:process.env.AXIOM_CHROMIUM || undefined});
try{for(const width of [320,390,1280]){
 const p=await browser.newPage({viewport:{width,height:900}}),requests=[],errors=[];p.on('pageerror',e=>errors.push(e.message));
 const base='http://localhost:43177/';
 await p.route('**/*',r=>{const req=r.request().url();if(!req.startsWith(base)){requests.push(req);return r.abort()};const file=req.slice(base.length)||'index.html';if(!['index.html','style.css','main.mjs','console.mjs'].includes(file))return r.abort();return r.fulfill({body:fs.readFileSync(path.join(__dirname,file)),contentType:file.endsWith('.mjs')?'text/javascript':file.endsWith('.css')?'text/css':'text/html'})});
 await p.goto(base);await p.getByRole('link',{name:'Console',exact:true}).click();await p.getByRole('heading',{name:'Manage your Axiom connections.'}).waitFor();
 assert(await p.getByRole('status').getByText('Firebase project not connected.',{exact:false}).isVisible());
 for(const b of ['Register site','Pair desktop','Issue scoped key','Revoke key','Review renewal','Purchase license','Download runtime'])for(const btn of await p.getByRole('button',{name:b,exact:true}).all())assert(await btn.isDisabled());
 assert.equal(await p.locator('a.wordmark').count(),1);assert.equal(await p.getByRole('link',{name:'View versioned source'}).getAttribute('href'),'https://github.com/wwwourstudio/Axiom/tree/08a688652fc5ad1ef3276b9e43a59811255efe8d/kits/axiom-site-v1');
 assert(await p.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));assert.deepEqual(errors,[]);assert.deepEqual(requests,[]);
 await p.screenshot({path:path.join(__dirname,'reference-'+width+'.png'),fullPage:true});
 await p.close();console.log('PASS '+width+'px reference UI: responsive, honest unconfigured status, 8 unavailable controls, no external requests');
}}finally{await browser.close()}
})().catch(e=>{console.error(e);process.exitCode=1});
