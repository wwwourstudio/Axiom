import fs from 'node:fs';
import path from 'node:path';
import {execFileSync} from 'node:child_process';
import {createHash} from 'node:crypto';
import {benchmark,extract} from './ranker.mjs';
const [root,ref]=process.argv.slice(2);
if(!root||!ref||!(/^[a-f0-9]{40}$/.test(ref)))throw Error('Supply local Mathlib checkout and exact commit SHA');
const actual=execFileSync('git',['-C',root,'rev-parse','HEAD'],{encoding:'utf8'}).trim();
if(actual!==ref)throw Error('Checkout does not match pinned commit');
const paths=JSON.parse(fs.readFileSync(new URL('../source-paths.json',import.meta.url),'utf8'));
const sources=paths.map(p=>{const content=execFileSync('git',['-C',root,'show',ref+':'+p],{encoding:'utf8',maxBuffer:16*1024*1024});return {path:p,sha256:createHash('sha256').update(content).digest('hex'),rs:extract(content)};});
console.log(JSON.stringify({ref,sources:sources.map(({path,sha256,rs})=>({path,sha256,declarations:rs.length})),...benchmark(sources)},null,2));

