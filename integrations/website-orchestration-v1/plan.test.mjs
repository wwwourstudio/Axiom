import test from "node:test";
import assert from "node:assert/strict";
import { plan,LIMITS } from "./plan.mjs";
const n=(id,kind="navigation",over={})=>({id,kind,goal:id,deps:[],required:[],accepted:[],facts:[],state:"pending",estimatedMs:2000,kernel:null,...over});
const req=(nodes,over={})=>({kind:"website_plan",scope:"offline-synthetic",invited:true,remainingMs:20000,remainingInstances:4,nodes,notes:[],kernels:[],...over});
const note=(id,over={})=>({nodeId:id,status:"attempted",facts:[],missing:[],strategies:["inspect"],check:null,evidence:null,effortMs:3000,...over});
const checked=(id,over={})=>note(id,{status:"checked",check:"native-test",evidence:"receipt-01",...over});
const assertAction=(r,a,id)=>{const out=plan(r);assert.equal(out.status,"proposed");assert.equal(out.action,a);assert.equal(out.nodeId,id);assert.equal(out.execution,"none");return out;};
test("invitation and missing material assumptions",()=>{
 assertAction(req([n("draft")],{invited:false}),"decline",null);
 const a=assertAction(req([n("venue","form",{required:["date","room"],accepted:["date"]})]),"clarify","venue");assert.deepEqual(a.missing,["room"]);
});
test("reported reusable kernel still requires validation",()=>{
 const k={id:"key-01",goal:"route",check:"code-check",evidence:"receipt-01"};
 const a=assertAction(req([n("route","navigation",{kernel:k.id})],{kernels:[k]}),"reuse","route");assert.equal(a.verification,"caller-references-only");
 assertAction(req([n("route","navigation",{kernel:k.id})],{kernels:[{...k,goal:"unrelated"}]}),"assign","route");
});
test("candidate verify, checked evidence required and no all-done claim of actual proof",()=>{
 assertAction(req([n("row","layout",{state:"candidate"})]),"verify","row");
 assert.equal(plan(req([n("row","layout",{state:"checked"})])).status,"rejected");
 assertAction(req([n("row","layout",{state:"checked"})],{notes:[checked("row")]}),"review",null);
});
test("10s effort checkpoint and budget constraints are never executable",()=>{
 const r=req([n("route")],{notes:[note("route",{effortMs:9999})],remainingMs:1000});
 assertAction(r,"decompose","route");
 const a=assertAction(req([n("route","navigation",{estimatedMs:1})],{notes:[note("route",{effortMs:9999})]}),"assign","route");assert.equal(a.maxMs,1);
 const b=assertAction(req([n("route")],{notes:[note("route",{effortMs:10000})]}),"decompose","route");assert.equal(b.reason,"10-second-checkpoint");
 assertAction(req([n("route")],{remainingInstances:0}),"escalate","route");
 assertAction(req([n("route")],{remainingMs:0}),"escalate","route");
 assertAction(req([n("route","navigation",{state:"blocked"})]),"escalate","route");
});
test("DAG impact, dependency-local notes, immutable caller data",()=>{
 const nodes=[n("first","navigation",{state:"checked",facts:["fact-one"]}),n("second","layout",{deps:["first"]}),n("other","form",{state:"checked",facts:["fact-two"]}),n("third","layout",{deps:["second"]})];
 const notes=[checked("first",{facts:["fact-one"]}),checked("other",{facts:["fact-two"]}),note("second")],r=req(nodes,{notes}),before=JSON.stringify(r);
 const a=assertAction(r,"assign","second");assert.deepEqual(a.notes.map(x=>x.nodeId),["first","second"]);assert.equal(JSON.stringify(r),before);
});
test("malformed, duplicate tasks, unrelated claims and cycles fail closed",()=>{
 const base=req([n("a")]);
 const cases=[null,{}, {...base,extra:"unknown"}, {...base,scope:"live"}, {...base,invited:"true"}, {...base,remainingMs:-1},req([n("a"),n("a")]),req([n("a"),n("b","navigation",{goal:"a"})]),req([n("a","navigation",{deps:["b"]}),n("b","layout",{deps:["a"]})]),req([n("a","navigation",{deps:["missing"]})]),req([n("a")],{notes:[note("b")]}),req([n("a")],{notes:[note("a",{facts:["unlisted"]})]}),req([n("a")],{notes:[note("a",{missing:["unlisted"]})]}),req([n("a")],{notes:[note("a"),note("a")]}),req([n("a","navigation",{accepted:["unlisted"]})]),req([n("a","navigation",{state:"checked",required:["date"]})],{notes:[checked("a")]}),req([n("a","navigation",{state:"checked",deps:["b"]}),n("b")],{notes:[checked("a")]}),req([n("a")],{notes:[note("a",{status:"checked"})]}),req([n("a")],{kernels:[{id:"k",goal:"a",check:"test",evidence:"r"},{id:"k",goal:"b",check:"test",evidence:"r"}]}),req(Array.from({length:65},(_,i)=>n("a"+i))),req([n("a")],{notes:Array.from({length:129},()=>note("a"))})];
 for(const r of cases)assert.deepEqual(plan(r),{status:"rejected",reason:"invalid-bounded-website-request",execution:"none"});
});
test("held-out synthetic task families: evaluator decisions never enter planner",()=>{
 // New task families inspired by public domain principles, not customer data or training labels.
 const cases=[
  {input:req([n("keyboard-modal","layout",{state:"candidate"})]),expected:["verify","keyboard-modal"]},
  {input:req([n("delivery-choice","form",{required:["fulfillment"]})]),expected:["clarify","delivery-choice"]},
  {input:req([n("static-texture","render",{estimatedMs:5000})],{notes:[note("static-texture",{effortMs:10000})]}),expected:["decompose","static-texture"]},
  {input:req([n("account-config","configuration")],{remainingInstances:0}),expected:["escalate","account-config"]},
  {input:req([n("print-layout","export",{kernel:"known-print"})],{kernels:[{id:"known-print",goal:"print-layout",check:"test-00",evidence:"r-00"}]}),expected:["reuse","print-layout"]},
  {input:req([n("image-alt","documentation")]),expected:["assign","image-alt"]},
 ];
 let matches=0;for(const {input,expected} of cases){const p=plan(input);assert.deepEqual([p.action,p.nodeId],expected);matches++;}
 console.log("Deterministic synthetic contract evaluation:",matches+"/"+cases.length,"; no learned model or production website success claim.");
});

test("distinct independent nodes resume only when their own prerequisite is checked",()=>{
 const nodes=[n("leaf","layout"),n("child","form",{deps:["leaf"]}),n("unrelated","navigation"),n("blocked-leaf","export",{state:"blocked"}),n("other-child","documentation",{deps:["blocked-leaf"]})];
 const before=plan(req(nodes,{remainingInstances:4}));
 assert.deepEqual(new Set(before.frontier.ready),new Set(["leaf","unrelated","blocked-leaf"]));
 assert.deepEqual(before.frontier.blocked.map(x=>[x.nodeId,x.missingDependencies]),[["child",["leaf"]],["other-child",["blocked-leaf"]]]);
 assert.deepEqual(new Set(before.frontier.proposals.filter(p=>p.action==="assign").map(p=>p.nodeId)),new Set(["leaf","unrelated"]));
 const shifted=nodes.map(v=>v.id==="leaf"?{...v,state:"checked"}:v);
 const after=plan(req(shifted,{notes:[checked("leaf")],remainingMs:3000,remainingInstances:1}));
 assert.deepEqual(new Set(after.frontier.ready),new Set(["child","unrelated","blocked-leaf"]));
 assert.deepEqual(after.frontier.blocked.map(x=>x.nodeId),["other-child"]);
 assert.equal(after.frontier.proposals.filter(p=>p.action==="assign").length,1);
 assert.ok(after.frontier.proposals.filter(p=>p.action==="assign").reduce((sum,p)=>sum+p.maxMs,0)<=3000);
 assert.equal(after.frontier.remainingInstances,0);
 assert.ok(!after.frontier.proposals.find(p=>p.nodeId==="unrelated").notes.some(p=>p.nodeId==="leaf"));
});

test("reordered semantic set IDs cannot duplicate handoff effort",()=>{
 const a=n("scope","form",{required:["ask-a","ask-b"],facts:["fact-a","fact-b"]});
 const p=note("scope",{facts:["fact-a","fact-b"],missing:["ask-a","ask-b"],strategies:["inspect","compare"],effortMs:5000});
 const duplicate={...p,facts:[...p.facts].reverse(),missing:[...p.missing].reverse(),strategies:[...p.strategies].reverse()};
 assert.equal(plan(req([a],{notes:[p,duplicate]})).status,"rejected");
});
