const {chromium}=require('playwright-core'),fs=require('fs');
(async()=>{const b=await chromium.launch({executablePath:'/tmp/chromium',headless:true,args:['--no-sandbox','--disable-dev-shm-usage']});const html=fs.readFileSync('g12-pinned-exact.html','utf8'),results=[];for(const width of [320,360,390,430,600,759,760,768,899,900,1024,1440])for(const font of [16,24,32])for(const spacing of [false,true]){
const p=await b.newPage({viewport:{width,height:900}});const c=await p.context().newCDPSession(p);await c.send('Page.setFontSizes',{fontSizes:{standard:font,fixed:font}});await p.route('**/*',r=>r.fulfill({contentType:'text/html',body:html}));await p.goto('http://axiom.local/');if(spacing)await p.addStyleTag({content:'*{letter-spacing:.12em!important;word-spacing:.16em!important;line-height:1.5!important}p{margin-bottom:2em!important}'});
for(const route of ['home','research','quote']){
await p.locator('#nav-'+route).click();await p.locator('#'+route).waitFor();if(route==='quote')await p.locator('#consent').check();
const v=await p.evaluate(()=>[...document.querySelectorAll('a,button,input,select')].filter(e=>e.getBoundingClientRect().width&&!e.disabled).map(e=>e.id));
await p.keyboard.press('Tab');
for(const id of v){await p.locator('#'+id).focus();const x=await p.evaluate(id=>{const e=document.getElementById(id),r=e.getBoundingClientRect(),s=getComputedStyle(e),pad=parseFloat(s.outlineWidth)+parseFloat(s.outlineOffset),outer={left:r.left-pad,right:r.right+pad,top:r.top-pad,bottom:r.bottom+pad};const a=[...document.querySelectorAll('a,button,input,select,header strong')].filter(o=>o!==e&&o.getBoundingClientRect().width).map(o=>{const z=o.getBoundingClientRect(),w=Math.min(z.right,outer.right)-Math.max(z.left,outer.left),h=Math.min(z.bottom,outer.bottom)-Math.max(z.top,outer.top);return {id:o.id||o.tagName,w,h,area:Math.max(0,w)*Math.max(0,h)}}).filter(o=>o.area>.5);return {id,outline:s.outlineStyle,focus:e.matches(':focus-visible'),overflow:Math.max(0,-outer.left,outer.right-innerWidth),overlaps:a};},id);if(x.overlaps.length||x.overflow>.5)results.push({width,font,spacing,route,...x});}
}await p.close();
}
console.log(JSON.stringify(results));await b.close()})()
