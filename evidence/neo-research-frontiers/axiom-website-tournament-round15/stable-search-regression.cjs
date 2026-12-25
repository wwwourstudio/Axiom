// Author: Uncle Ted. Intentional research filter state regression.
const fs=require('fs'),crypto=require('crypto'),{chromium}=require('playwright-core');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
const base=fs.readFileSync('g14-pinned-exact.html','utf8');
if(hash(base)!=='5b659b8d812962698b37f27583d04905a6d05dce4f0a13a6a477d3b777163576')throw Error('immutable G14 mismatch');
const candidate=process.env.CANDIDATE||'g14-pinned-exact.html',html=fs.readFileSync(candidate,'utf8');
(async()=>{const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox','--disable-dev-shm-usage']});const p=await b.newPage(),c=await p.context().newCDPSession(p);let net=0,rows=[],errors=[];await p.route('**/*',r=>{net++;return r.abort()});p.on('pageerror',e=>errors.push(e.message));
const read=async()=>p.evaluate(()=>({ids:[...document.querySelectorAll('.record:not([hidden])')].map(x=>x.dataset.key),count:document.querySelector('#search-result').textContent,status:document.querySelector('#evidence-status').textContent,expanded:document.querySelector('#details').getAttribute('aria-expanded')==='true',query:document.querySelector('#search').value,active:document.activeElement.id}));
const enterResearch=async markup=>{await p.goto('about:blank');await p.setContent(markup);await p.locator('#nav-research').click();await p.locator('#research').waitFor()};
await enterResearch(base);
let collapsed=await p.locator('.record').evaluateAll(rs=>rs.map(x=>[x.dataset.key,(x.dataset.key+' '+x.textContent).toLowerCase()]));await p.locator('#details').click();let expanded=await p.locator('.record').evaluateAll(rs=>rs.map(x=>[x.dataset.key,(x.dataset.key+' '+x.textContent).toLowerCase()]));
const expected=q=>collapsed.filter(([id,t],i)=>t.includes(q.trim().toLowerCase())||expanded[i][1].includes(q.trim().toLowerCase())).map(x=>x[0]);
const assertStable=(q)=>{const ids=expected(q);return x=>JSON.stringify(x.ids)===JSON.stringify(ids)&&x.count===ids.length+' records'&&x.query===q};
const queries=process.env.HOLDOUT?['fictional','12/12',' sample checks ','GEOMETRY','hide details','native proof or execution','boundary','zz nonexistent','']:['fictional evidence','12/12 sample checks','not a native proof','show details','hide details','boundary','geometry','NO SUCH RECORD',''];
const widths=process.env.HOLDOUT?[341,599,899,1060]:[320,390,768,1440],fonts=process.env.HOLDOUT?[22,40]:[16,32];
for(const width of widths)for(const font of fonts){
await p.setViewportSize({width,height:600});await enterResearch(html);await c.send('Page.setFontSizes',{fontSizes:{standard:font,fixed:font}});
for(const q of queries)for(const start of [false,true]){
 await p.locator('#search').fill('');if((await read()).expanded!==start)await p.locator('#details').click();
 await p.locator('#search').fill(q);let initial=await read(),check=assertStable(q),ok=check(initial)&&initial.expanded===start;
 let after=null,refresh=null,focusOk=true,statusOk=true;
 if(initial.ids.includes('boundary')){
  await p.locator('#details').focus();await p.keyboard.press('Enter');after=await read();
  focusOk=after.active==='details';
  statusOk=after.expanded?(after.status==='Fictional evidence: 12/12 sample checks. This is not a native proof or execution.'):after.status==='';
  ok=ok&&check(after)&&after.expanded!==start&&focusOk&&statusOk;
  await p.locator('#search').evaluate(e=>e.dispatchEvent(new Event('input',{bubbles:true})));refresh=await read();
  ok=ok&&check(refresh)&&JSON.stringify(after.ids)===JSON.stringify(refresh.ids)&&after.count===refresh.count;
 }else if(expected(q).includes('boundary'))ok=false;
 rows.push({width,font,q,start,expected:expected(q),initial,after,refresh,focusOk,statusOk,ok});
}}
let failures=rows.filter(x=>!x.ok);let result={engine:b.version(),candidate,sha:hash(html),holdout:!!process.env.HOLDOUT,rows:rows.length,pass:rows.length-failures.length,fail:failures.length,networkRequests:net,pageErrors:errors,failures,details:rows};fs.writeFileSync(process.env.OUT||'stable-search-regression.json',JSON.stringify(result));console.log(JSON.stringify({candidate,engine:b.version(),rows:rows.length,pass:result.pass,fail:result.fail,net,errors,examples:failures.slice(0,2)}));await b.close();if(failures.length||net||errors.length)process.exitCode=1})().catch(e=>{console.error(e);process.exitCode=2})
