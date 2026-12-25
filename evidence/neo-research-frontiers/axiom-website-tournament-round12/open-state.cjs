// Author: Uncle Ted. G8 additional open-state visual audit; frozen tests unchanged.
const fs=require('fs'),crypto=require('crypto'),{chromium}=require('playwright-core');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
(async()=>{const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox','--disable-dev-shm-usage']});const p=await b.newPage();let net=0;await p.route('**/*',r=>{net++;return r.abort()});const rows=[];try{for(const [tag,file] of [['before','g11-pinned-exact.html'],['after','champion.html']])for(const w of [320,360,390,430,600,759,760,768,899,1440])for(const route of ['research','quote']){
 await p.goto('about:blank');await p.setViewportSize({width:w,height:900});await p.setContent(fs.readFileSync(file,'utf8'));await p.locator('#nav-'+route).click();await p.locator('#'+route).waitFor({state:'visible'});
 if(route==='research')await p.locator('#details').click();else {await p.locator('#units').selectOption('5');await p.locator('#consent').check();await p.locator('#prepare').click();}
 const status=route==='research'?'#evidence-status':'#quote-status';
 const m=await p.locator(status).evaluate(e=>({text:e.textContent,visible:e.getBoundingClientRect().height>0,overflow:e.scrollHeight>e.clientHeight+1||e.scrollWidth>e.clientWidth+1,height:e.getBoundingClientRect().height,lineHeight:getComputedStyle(e).lineHeight}));
 const s=tag+'-open-'+route+'-'+w+'.png';await p.screenshot({path:s,fullPage:true});rows.push({tag,width:w,route,...m,path:s,sha256:hash(fs.readFileSync(s))});
 } const pass=net===0&&rows.every(x=>x.visible&&!x.overflow&&x.text.includes(x.route==='research'?'not a native proof':'no charge'));fs.writeFileSync('open-state.json',JSON.stringify({engine:b.version(),networkRequests:net,rows,pass},null,2)+'\n');if(!pass)process.exitCode=1;console.log(JSON.stringify({pass,net,rows:rows.map(x=>[x.tag,x.route,x.width,x.height,x.overflow])}));
 }finally{await b.close()}})().catch(e=>{console.error(e);process.exitCode=1});
