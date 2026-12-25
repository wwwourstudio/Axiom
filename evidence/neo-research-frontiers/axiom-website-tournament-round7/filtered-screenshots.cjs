// Author: Uncle Ted. Direct visible interaction proof of filtered research & focused header.
const fs=require('fs'),crypto=require('crypto'),{chromium}=require('playwright-core');
const hash=x=>crypto.createHash('sha256').update(x).digest('hex');
(async()=>{const b=await chromium.launch({headless:true,executablePath:process.env.CHROMIUM_PATH,args:['--no-sandbox','--disable-dev-shm-usage']});const p=await b.newPage();let net=0;await p.route('**/*',r=>{net++;return r.abort()});const rows=[];try{
 for(const [tag,file] of [['before','g6-pinned-exact.html'],['after','champion.html']]){
  await p.goto('about:blank');await p.setViewportSize({width:1440,height:900});await p.setContent(fs.readFileSync(file,'utf8'));await p.locator('#art').evaluate(x=>x.decode());await p.keyboard.press('Tab');await p.keyboard.press('Tab');
  for(const [name,action]of [['focus',async()=>{}],['filtered',async()=>{await p.keyboard.press('Enter');await p.locator('#research').waitFor({state:'visible'});await p.locator('#search').fill('geometry');}]]){
    await action();const path=tag+'-'+name+'-1440.png';await p.screenshot({path,fullPage:true});rows.push({path,sha256:hash(fs.readFileSync(path))});
  }
 }
 fs.writeFileSync('filtered-screenshots.json',JSON.stringify({engine:b.version(),rows,networkRequests:net},null,2)+'\n');if(net!==0)throw Error('network');
 }finally{await b.close()}})().catch(e=>{console.error(e);process.exitCode=1})
