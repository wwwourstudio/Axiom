// Exact reference functions extracted from frame-study.mjs SHA-256 fa7d62f1b77b78d6c5e4d0802f33f22a9e74afb80b25c60d893fc10a20264960.
// The upstream training/teacher assertion is omitted: this is a decoder-only test.
import {readFileSync} from "node:fs";
import {createHash} from "node:crypto";
import assert from "node:assert/strict";
const SIZE=8,PIX=4,W=SIZE*PIX,H=W;
const FLOOR=[29,41,55],WALL=[116,77,83],MARKER=[108,231,245];
const ACTIONS=[[-1,0],[0,-1],[1,0]]; // left/up/right, no diagonal
const seedRng=seed=>()=>{seed=(1664525*seed+1013904223)>>>0;return seed/4294967296;};
const hash=x=>createHash('sha256').update(typeof x==='string'?x:JSON.stringify(x)).digest('hex');
function world(seed){const rng=seedRng(seed);return Array.from({length:64},(_,i)=>rng()<.22?1:0);}
const good=(x,y)=>Number.isInteger(x)&&Number.isInteger(y)&&x>=0&&x<SIZE&&y>=0&&y<SIZE;
function paint(frame,x,y,color){for(let yy=y*PIX;yy<(y+1)*PIX;yy++)for(let xx=x*PIX;xx<(x+1)*PIX;xx++){const i=(yy*W+xx)*3;frame.set(color,i)}}
function render(map,x,y){assert(good(x,y)&&map[y*SIZE+x]===0);const frame=new Uint8Array(W*H*3);for(let yy=0;yy<SIZE;yy++)for(let xx=0;xx<SIZE;xx++)paint(frame,xx,yy,map[yy*SIZE+xx]?WALL:FLOOR);paint(frame,x,y,MARKER);return frame}

const digest=s=>createHash("sha256").update(s).digest("hex");
const rows=[];
for(let i=0;i<24;i++){const seed=21001+i,map=world(seed),open=map.map((v,j)=>v===0?j:-1).filter(j=>j>=0);const idx=open[i%3===0?0:i%3===1?open.length-1:Math.floor(seedRng(seed^888)()*open.length)]; const frame=render(map,idx%8,Math.floor(idx/8)); rows.push({seed,map:map.join(""),x:idx%8,y:Math.floor(idx/8),rgbSha256:digest(frame)});}
const fixture=JSON.parse(readFileSync(new URL("./fixtures.json",import.meta.url),"utf8"));
assert.equal(fixture.sourceSha256,"fa7d62f1b77b78d6c5e4d0802f33f22a9e74afb80b25c60d893fc10a20264960");
assert.deepEqual(rows,fixture.rows);
console.log(JSON.stringify({referenceFrames:rows.length,referencePixels:rows.length*1024,exact:true}));
