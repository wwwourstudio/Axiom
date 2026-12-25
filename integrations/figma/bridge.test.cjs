const {test}=require("node:test"),assert=require("node:assert/strict"),{execFileSync}=require("node:child_process"),path=require("node:path");
const {validate,start}=require("./code.js");
const raw=execFileSync(process.execPath,[path.join(__dirname,"emit-plan.mjs")],{encoding:"utf8"});
function api(){
 const page={id:"p"},nodes=[],msgs=[],fonts=[];
 const o={currentPage:page,viewport:{bounds:{x:10,y:20,width:1000,height:600}},showUI(){},ui:{postMessage:m=>msgs.push(m)},async loadFontAsync(f){fonts.push(f)},createFrame(){return node("FRAME")},createRectangle(){return node("RECTANGLE")},createText(){return node("TEXT")}};
 function node(type){const n={type,children:[],parent:page,removed:false,appendChild(c){c.parent=this;this.children.push(c)},resize(w,h){this.width=w;this.height=h},remove(){this.removed=true}};nodes.push(n);return n}
 return {o,nodes,msgs,fonts,page};
}
test("emitted plan is bounded, valid and original",()=>assert.equal(validate(raw).cards.length,3));
test("reject malformed, arbitrary operations, oversize, unknown fields, control characters, bad hex",()=>{
 for(const s of ["{", "x".repeat(12001), JSON.stringify({...JSON.parse(raw),js:"eval()"}),JSON.stringify({...JSON.parse(raw),width:9999}),JSON.stringify({...JSON.parse(raw),title:"a\nb"}),JSON.stringify({...JSON.parse(raw),palette:{...JSON.parse(raw).palette,accent:"url(x)"}})])assert.throws(()=>validate(s));
});
test("preview only; approval required, one nested editable root, replay denied",async()=>{
 const a=api();start(a.o,"");await a.o.ui.onmessage({type:"apply",token:1});assert.equal(a.nodes.length,0);
 await a.o.ui.onmessage({type:"preview",raw});assert.equal(a.nodes.length,0);const t=a.msgs.at(-1).token;
 await a.o.ui.onmessage({type:"apply",token:t});assert.equal(a.msgs.at(-1).type,"done");assert.equal(a.fonts.length,2);
 const roots=a.nodes.filter(n=>n.parent===a.page);assert.equal(roots.length,1);assert.equal(roots[0].layoutMode,"VERTICAL");assert.equal(roots[0].x,1074);assert.ok(a.nodes.some(n=>n.type==="TEXT"));assert.ok(a.nodes.some(n=>n.type==="RECTANGLE"));
 const count=a.nodes.length;await a.o.ui.onmessage({type:"apply",token:t});assert.equal(a.nodes.length,count);
});
test("invalidated or switched-page preview cannot apply",async()=>{
 const a=api();start(a.o,"");await a.o.ui.onmessage({type:"preview",raw});const t=a.msgs.at(-1).token;await a.o.ui.onmessage({type:"invalidate"});await a.o.ui.onmessage({type:"apply",token:t});assert.equal(a.nodes.length,0);
 await a.o.ui.onmessage({type:"preview",raw});a.o.currentPage={id:"other"};await a.o.ui.onmessage({type:"apply",token:a.msgs.at(-1).token});assert.equal(a.nodes.length,0);
});
test("font failure creates nothing; render failure cleans generated nodes",async()=>{
 const a=api();a.o.loadFontAsync=async()=>{throw Error("Font unavailable")};start(a.o,"");await a.o.ui.onmessage({type:"preview",raw});await a.o.ui.onmessage({type:"apply",token:a.msgs.at(-1).token});assert.equal(a.nodes.length,0);assert.equal(a.msgs.at(-1).type,"error");
 const b=api();b.o.createText=()=>{throw Error("Canvas failure")};start(b.o,"");await b.o.ui.onmessage({type:"preview",raw});await b.o.ui.onmessage({type:"apply",token:b.msgs.at(-1).token});assert.ok(b.nodes.every(n=>n.removed));assert.equal(b.msgs.at(-1).type,"error");
});
