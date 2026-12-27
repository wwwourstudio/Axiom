// Author: Uncle Ted. Read-only exact C12 route reproduction; no native proofs or training.
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {replay} from './core.mjs';
const [graph,dojo,heads,gpu] = process.argv.slice(2);
if(!graph||!dojo||!heads||!gpu) throw Error('usage: node reproduce.mjs graph.json dojo-checkpoint.json heads.json chip-gpu-receipt.json');
const read=p=>fs.readFileSync(p),sha=b=>createHash('sha256').update(b).digest('hex');
const gb=read(graph),db=read(dojo),hb=read(heads),rb=read(gpu);
if(sha(gb)!=='f5c868f5f9f374a1af928befb5d911ce8014d9ae1dc6595037ce214130e973c9'||sha(db)!=='e41967be1b56e4b49a298c023a86502174ad0841cbad31f9a291862d51181f0a'||sha(hb)!=='d6d49848c573438edfbc6aaf28c2e3c6011b17ad170bfb3416c423596ee7c299'||sha(rb)!=='f2ab2adf847601b2d99253f5a0d5aeee4dd3b679c7465810af1c98bf3e4c36c8')throw Error('pin mismatch');
console.log(JSON.stringify(replay(JSON.parse(db),JSON.parse(rb),JSON.parse(hb),JSON.parse(gb)),null,2));
