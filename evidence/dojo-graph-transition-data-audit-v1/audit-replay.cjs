#!/usr/bin/env node
// Read-only chronology; no model or proof production. Run at an exact full Axiom Git checkout.
'use strict';
const {execFileSync}=require('node:child_process');
const assert=require('node:assert/strict');
const refs=[
  {
    "ref": "3867fc7ecb14c2584561660f9447ab0d56402033",
    "sha": "cb43a642f7fa93dd56b2c0a43d38f59f0dd82c07",
    "audit": 649
  },
  {
    "ref": "09ae829a2b75a572a26f6c91759693be54340786",
    "sha": "b02a1176beaf44e4d869492f6325e78db0d95426",
    "audit": 672
  },
  {
    "ref": "efe4d1dd5edea1413ae63dd8483d7cef1254dd28",
    "sha": "1813976bd47ccd01c2cc99b0b8c89cefcec3c435",
    "audit": 692
  },
  {
    "ref": "d81f7b931574280015cd0e83458cb19a78e4933f",
    "sha": "bac5d29b9580e8525304d7592be892f670d94a36",
    "audit": 702
  },
  {
    "ref": "17e1ea7938f4437e777a3f081f402092b498f3eb",
    "sha": "cb78fbf2447d64227215d7c707efb3dc728f1cca",
    "audit": 705
  },
  {
    "ref": "7450a3e0a1c649c452802e9e03c1ac96d7a91dd9",
    "sha": "69c9ef3e729e12c0b372288fb69e54034e929cdf",
    "audit": 714
  },
  {
    "ref": "e8f044bfe0923e42742845202ff4fa66b02fa936",
    "sha": "87362825d0f497202895baf22fb0dafacabb1812",
    "audit": 731
  },
  {
    "ref": "d561fd35055570d37aa0238aec3b2063ac1aef64",
    "sha": "ab5420193596c50aca0d71aa0d2b9d2c3e1d5d90",
    "audit": 786
  },
  {
    "ref": "47b47420b0c6cd7d3eb5d9bb3728abd0e56abf5c",
    "sha": "0b7f26b6983284dce6889a2bd3f28b784d0a9bca",
    "audit": 817
  }
];
function evaluate(graphs) {
  const current = graphs[graphs.length-1];
  const families = Object.entries(current).filter(([k,v]) => k.startsWith("failureDriven") && Array.isArray(v.events)).map(([key,v]) => ({
    key, events:v.events.length, failed:v.events.filter(e=>e.exit===1).length, passed:v.events.filter(e=>e.exit===0).length, nonCompile:v.events.filter(e=>e.exit==null).length
  }));
  const transitions = [];
  for (let i=0;i<graphs.length-1;i++) {
    const a=graphs[i], b=graphs[i+1], A=new Set(a.nodes.filter(n=>n.status==="native_verified").map(n=>n.id));
    const next=new Set(b.nodes.filter(n=>n.status==="native_verified"&&!A.has(n.id)).map(n=>n.id));
    const ready=a.nodes.filter(n=>n.status.startsWith("open")&&(n.deps||[]).every(d=>A.has(d))).map(n=>n.id);
    const joint=ready.filter(id=>next.has(id));
    transitions.push({from:a.finalArchiveTheoremsAxiomAudited,to:b.finalArchiveTheoremsAxiomAudited,ready,joint,evaluable:joint.length>0,first:ready[0]??null,alphabetical:[...ready].sort()[0]??null,declared:a.nextReady??null,pass:joint.includes(ready[0]),alpha:joint.includes([...ready].sort()[0]),declaredPass:joint.includes(a.nextReady??ready[0])});
  }
  return {families, finiteNodes:current.nodes.length, edges:current.nodes.reduce((n,x)=>n+(x.deps||[]).length,0), status:current.nodes.reduce((a,n)=>(a[n.status]=(a[n.status]||0)+1,a),{}),physicalProofsClosed:current.actualPhysicalProofsClosed, transitions, evaluable:transitions.filter(t=>t.evaluable).length, firstPass:transitions.filter(t=>t.pass).length, alphaPass:transitions.filter(t=>t.alpha).length, declaredPass:transitions.filter(t=>t.declaredPass).length};
}
const graphs=refs.map(({ref,sha,audit})=>{
  const path=ref+":YangMillsDependencies.json";
  assert.equal(execFileSync("git",["rev-parse",path],{encoding:"utf8"}).trim(),sha);
  const graph=JSON.parse(execFileSync("git",["show",path],{encoding:"utf8",maxBuffer:4*1024*1024})).finiteSU2NativeBinding;
  assert.equal(graph.finalArchiveTheoremsAxiomAudited,audit);
  return graph;
});
console.log(JSON.stringify(evaluate(graphs),null,2));
