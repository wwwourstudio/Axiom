/* Axiom Figma bridge — project direction: Uncle Ted. */
(function () {
  "use strict";
  const FONTS = { regular:{family:"Inter",style:"Regular"}, bold:{family:"Inter",style:"Bold"} };
  const MAX = 12000;
  function exact(obj, keys) {
    if (!obj || typeof obj !== "object" || Array.isArray(obj) || Object.keys(obj).length !== keys.length ||
      !keys.every(k => Object.prototype.hasOwnProperty.call(obj,k))) throw Error("Unexpected or missing fields");
  }
  function string(s,max) {
    if (typeof s !== "string" || !s.trim() || s.length > max || /[\x00-\x1f\x7f]/.test(s)) throw Error("Invalid text");
    return s;
  }
  function color(s) {
    if(typeof s !== "string" || !/^#[0-9a-fA-F]{6}$/.test(s)) throw Error("Invalid color");
    return s;
  }
  function validate(raw) {
    if (typeof raw !== "string" || raw.length > MAX) throw Error("Plan must be JSON text under 12,000 characters");
    const p=JSON.parse(raw);
    exact(p,["version","title","subtitle","width","palette","cards","primaryAction"]);
    if(p.version!==1 || !Number.isInteger(p.width) || p.width<360 || p.width>1440) throw Error("Unsupported version or width");
    string(p.title,80); string(p.subtitle,180); string(p.primaryAction,55);
    exact(p.palette,["background","surface","text","muted","accent","onAccent"]);
    Object.values(p.palette).forEach(color);
    if (!Array.isArray(p.cards) || p.cards.length<1 || p.cards.length>8) throw Error("Use 1–8 cards");
    for(const c of p.cards) { exact(c,["title","value","description"]);string(c.title,60);string(c.value,55);string(c.description,220); }
    return p;
  }
  function solid(hex) {
    return [{type:"SOLID",color:{r:parseInt(hex.slice(1,3),16)/255,g:parseInt(hex.slice(3,5),16)/255,b:parseInt(hex.slice(5,7),16)/255}}];
  }
  async function render(api,p,page) {
    await Promise.all([api.loadFontAsync(FONTS.regular),api.loadFontAsync(FONTS.bold)]);
    if(api.currentPage!==page) throw Error("Page changed. Preview again.");
    const created=[];
    function frame(name,parent,fill,pad,spacing) {
      const f=api.createFrame(); created.push(f);
      if(parent)parent.appendChild(f);
      f.name=name;f.layoutMode="VERTICAL";
      f.primaryAxisSizingMode="AUTO";f.counterAxisSizingMode="FIXED";
      f.paddingLeft=f.paddingRight=f.paddingTop=f.paddingBottom=pad;
      f.itemSpacing=spacing; f.fills=solid(fill); f.clipsContent=false;
      if(parent) {f.layoutSizingHorizontal="FILL";f.cornerRadius=14;}
      return f;
    }
    function label(parent,name,value,size,fill,bold=false) {
      const n=api.createText();created.push(n);parent.appendChild(n);
      n.name=name;n.fontName=bold?FONTS.bold:FONTS.regular;n.fontSize=size;n.fills=solid(fill);
      n.characters=value;n.textAutoResize="HEIGHT";n.layoutSizingHorizontal="FILL";return n;
    }
    try {
      const c=p.palette;const root=frame("Axiom Draft — "+p.title,null,c.background,24,16);
      root.resize(p.width,100);
      root.primaryAxisSizingMode="AUTO";root.counterAxisSizingMode="FIXED";
      root.x=api.viewport.bounds.x+api.viewport.bounds.width+64;root.y=api.viewport.bounds.y;
      label(root,"Eyebrow","AXIOM / RESEARCH WORKSPACE",12,c.muted,true);
      label(root,"Title",p.title,30,c.text,true);label(root,"Subtitle",p.subtitle,16,c.muted);
      const divider=api.createRectangle();created.push(divider);root.appendChild(divider);
      divider.name="Accent";divider.resize(48,4);divider.fills=solid(c.accent);divider.cornerRadius=2;
      for(const item of p.cards){
        const card=frame(item.title,root,c.surface,16,8);
        label(card,"Label",item.title,14,c.muted,true);
        label(card,"Value",item.value,24,c.text,true);
        label(card,"Description",item.description,14,c.text);
      }
      const action=frame("Primary action (visual only)",root,c.accent,16,0);
      label(action,"Action",p.primaryAction,16,c.onAccent,true);
      return root;
    } catch(e) {
      for(const n of created.reverse()) {try{if(!n.removed)n.remove();}catch(_){}}
      throw e;
    }
  }
  function start(api,html) {
    let pending=null,version=0,busy=false;
    api.showUI(html,{width:460,height:650});
    const send=(m)=>api.ui.postMessage(m);
    api.ui.onmessage=async (m)=>{
      if(!m || typeof m!=="object")return;
      if(busy){send({type:"error",message:"Apply in progress"});return;}
      if(m.type==="invalidate"){pending=null;return;}
      if(m.type==="preview") {
        pending=null;
        try{const plan=validate(m.raw);pending={plan,page:api.currentPage,token:++version};
          send({type:"preview",plan,token:pending.token});
        }catch(e){send({type:"error",message:String(e.message)});}
      }else if(m.type==="apply"){
        if(!pending || m.token!==pending.token || api.currentPage!==pending.page){
          pending=null;send({type:"error",message:"Preview on this page before applying"});return;
        }
        const job=pending;pending=null;busy=true;
        try{const root=await render(api,job.plan,job.page);
          send({type:"done",message:"Created one editable frame: "+root.name});
        }catch(e){send({type:"error",message:String(e.message)});}
        finally{busy=false;}
      }
    };
  }
  if(typeof module!=="undefined" && module.exports)module.exports={validate,render,start};
  else start(figma,__html__);
})();
