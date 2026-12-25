// Author: Uncle Ted. Independent G8 visual geometry assertions, no changed frozen gates.
const fs=require('fs'),{chromium}=require('playwright-core');
(async()=>{const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox','--disable-dev-shm-usage']});const p=await b.newPage();let net=0;await p.route('**/*',r=>{net++;return r.abort()});const rows=[];try{
for(const [tag,file] of [['before','g12-pinned-exact.html'],['after','champion.html']])for(const width of [320,360,390,430,600,759,760,768,820,899,900,1024,1440,1920])for(const state of ['home','research-open','research-filter','quote-open']){
 await p.goto('about:blank');await p.setViewportSize({width,height:900});await p.setContent(fs.readFileSync(file,'utf8'));const route=state.split('-')[0];
 if(route!=='home'){await p.locator('#nav-'+route).click();await p.locator('#'+route).waitFor({state:'visible'});}
 if(state==='research-open')await p.locator('#details').click();
 if(state==='research-filter')await p.locator('#search').fill('geometry');
 if(state==='quote-open'){await p.locator('#units').selectOption('5');await p.locator('#consent').check();await p.locator('#prepare').click();}
 const m=await p.evaluate(({route})=>{const root=document.querySelector('#'+route),vis=e=>!!(e.offsetWidth||e.offsetHeight),rect=e=>{const r=e.getBoundingClientRect();return {l:r.left,r:r.right,t:r.top,b:r.bottom,w:r.width,h:r.height}},over=(a,b)=>Math.min(a.r,b.r)-Math.max(a.l,b.l)>1&&Math.min(a.b,b.b)-Math.max(a.t,b.t)>1;
 const controls=[...root.querySelectorAll('button,input[type=search],select,.consent')].filter(vis),cards=[...root.querySelectorAll('.record')].filter(vis);
 const overlaps=[];for(const group of [controls,cards])for(let i=0;i<group.length;i++)for(let j=i+1;j<group.length;j++)if(over(rect(group[i]),rect(group[j])))overlaps.push([group[i].id||group[i].dataset.key,group[j].id||group[j].dataset.key]);
 const textEls=[...root.querySelectorAll('p,h1,h2,label,.status,button')].filter(vis);
 const rawOverflow=textEls.filter(e=>e.scrollHeight>e.clientHeight+1||e.scrollWidth>e.clientWidth+1).map(e=>({id:e.id||e.textContent.slice(0,40),dy:e.scrollHeight-e.clientHeight,dx:e.scrollWidth-e.clientWidth,overflowX:getComputedStyle(e).overflowX,overflowY:getComputedStyle(e).overflowY}));
 // A font glyph extending beyond its line box with CSS overflow:visible is not clipped.
 // Actual text range must stay inside every ancestor clipping box and not overlap sibling text.
 const clipping=[];for(const e of textEls){const range=document.createRange();range.selectNodeContents(e);const rr=range.getBoundingClientRect();let a=e;while(a&&a!==document.body){const cs=getComputedStyle(a),ar=a.getBoundingClientRect();if((cs.overflowX!=='visible'&&(rr.left<ar.left-1||rr.right>ar.right+1))||(cs.overflowY!=='visible'&&(rr.top<ar.top-1||rr.bottom>ar.bottom+1)))clipping.push(e.id||e.textContent.slice(0,40));a=a.parentElement}}
 const textOverlap=[];for(let i=0;i<textEls.length;i++)for(let j=i+1;j<textEls.length;j++){const a=textEls[i],b=textEls[j];if(a.contains(b)||b.contains(a))continue;const r1=document.createRange(),r2=document.createRange();r1.selectNodeContents(a);r2.selectNodeContents(b);const x=r1.getBoundingClientRect(),y=r2.getBoundingClientRect();if(x.width>0&&y.width>0&&x.height>0&&y.height>0&&over({l:x.left,r:x.right,t:x.top,b:x.bottom},{l:y.left,r:y.right,t:y.top,b:y.bottom}))textOverlap.push([a.id||a.textContent.slice(0,25),b.id||b.textContent.slice(0,25)]);}
 overlaps.push(...textOverlap);
 return {overlaps,clipping,rawOverflow,routeHeight:root.getBoundingClientRect().height,controls:controls.map(e=>({id:e.id||'consent',...rect(e)})),cards:cards.map(e=>({key:e.dataset.key,...rect(e)}))};
 },{route});rows.push({tag,width,state,...m});
}
const pass=net===0&&rows.every(x=>!x.overlaps.length&&!x.clipping.length);fs.writeFileSync('layout-audit.json',JSON.stringify({engine:b.version(),rows,networkRequests:net,pass},null,2)+'\n');console.log(JSON.stringify({pass,net,count:rows.length,failures:rows.filter(x=>x.overlaps.length||x.clipping.length)}));if(!pass)process.exitCode=1
}finally{await b.close()}})().catch(e=>{console.error(e);process.exitCode=1});
