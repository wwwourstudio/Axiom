// Reproducible read-only extractor for frozen repository source/log pairs.
// Run from exact Axiom checkout: node <this file> <pairs JSON> > index.json
import fs from 'node:fs';
const pairs=JSON.parse(fs.readFileSync(process.argv[2],'utf8'));
const rows=[];
for(const p of pairs){
 let lines=fs.readFileSync(p.sourcePath,'utf8').split('\n'),raw=fs.readFileSync(p.logPath,'utf8');
 let audits=[...raw.matchAll(/^'([^']+)' (?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)/gm)].map(m=>({qualified:m[1],axioms:(m[2]||'').split(',').map(z=>z.trim()).filter(Boolean),logLine:raw.slice(0,m.index).split('\n').length}));
 let err=[...raw.matchAll(/^.*?\.lean:(\d+):(\d+): error: (.*)$/gm)].map(m=>({line:+m[1],col:+m[2],message:m[3]}));
 let imports=lines.filter(l=>/^import /.test(l)),ns='';
 for(let i=0;i<lines.length;i++){
   let l=lines[i];if(/^namespace /.test(l))ns=l.slice(10).trim();
   let match=l.match(/^theorem ([A-Za-z0-9_']+)/);if(!match)continue;
   let name=match[1],j=i+1;while(j<lines.length&&!lines[j].startsWith('#print axioms ')&&!lines[j].startsWith('theorem '))j++;
   let block=lines.slice(i,j).join('\n'),split=block.indexOf(' := by');if(split<0)continue;
   let goal=block.slice(0,split).replace(/^theorem [A-Za-z0-9_']+/,'theorem _'),action=block.slice(split+6).trim();
   let audit=audits.find(a=>a.qualified===ns+'.'+name); // exact qualified name only
   let errors=err.filter(e=>e.line>=i+1&&e.line<=j);
   let fixture=/Fixture/.test(ns),diagnostic=/^inspect_/.test(action),known=!!audit,standard=audit?.axioms.every(a=>['propext','Classical.choice','Quot.sound'].includes(a));
   let status=diagnostic?'diagnostic-only':!known?'unknown-no-audit':errors.length||!standard?'native-rejected':'native-accepted';
   let family=fixture?'qualification-controls-excluded':ns==='AxiomWilsonStationaryCandidate'?'C04-transfer-continuity-bound':/rawRestrict|rawSigma|finiteMu|finiteSigmaValid/.test(name)&&!/energyFiber/.test(name)?'C12-raw-measure-trim':/preferredTrace/.test(name)?'C12-preferred-source-trace':/componentEnergy|energyFiber|[Ff]iber|[Pp]laquette.*[Cc]onstant/.test(name)?'C12-retained-component-energy':'other';
   rows.push({id:p.name+':'+name+':'+(i+1),family,fixture,diagnostic,decl:name,namespace:ns,goal,action,line:i+1,endLine:j,imports,sourceBlob:p.sourceBlob,logBlob:p.logBlob,ref:p.ref,path:p.sourcePath,logPath:p.logPath,audit,errors,status});
 }
}
console.log(JSON.stringify(rows,null,2));