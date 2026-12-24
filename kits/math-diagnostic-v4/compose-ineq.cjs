// Uncle Ted. Bounded exact polynomial certificate synthesis for Int inequalities.
// Generate Lean witnesses from statement alone; never accept a proof without independent Lean.
function composeIneq(s){
 const m=s.match(/^∀\s+([a-zA-Z][a-zA-Z0-9_]*(?:\s+[a-zA-Z][a-zA-Z0-9_]*)*)\s*:\s*Int\s*,\s*(.+)$/u);if(!m||s.length>1200)return null;let names=m[1].split(/\s+/),idx=new Map(names.map((x,i)=>[x,i])),n=names.length;if(n>10||idx.size!==n||names.some(x=>x.startsWith('h')))return null;
 const zero=()=>Array(n).fill(0),key=a=>a.join(','),vec=k=>k.split(',').map(Number),add=(a,b)=>a.map((x,i)=>x+b[i]),half=a=>a.map(x=>x/2),even=a=>a.every(x=>x%2===0);
 function parse(str){let t=str.match(/[a-zA-Z][a-zA-Z0-9_]*|[0-9]+|[+*^()\-]/g)||[],i=0;if(t.join('')!==str.replace(/\s+/g,'')||t.length>220)throw Error('syntax');function atom(){let x=t[i++];if(x==='('){let a=sum();if(t[i++]!==')')throw Error('paren');return a}if(x==='-')return{op:'neg',a:atom()};if(idx.has(x)||/^\d+$/.test(x||''))return{op:'atom',x};throw Error('atom')}function power(){let a=atom();if(t[i]==='^'){i++;let k=Number(t[i++]);if(k!==2)throw Error('power');a={op:'pow',a}}return a}function product(){let a=power();while(t[i]==='*'){i++;a={op:'*',a,b:power()}}return a}function sum(){let a=product();while(t[i]==='+'||t[i]==='-'){let op=t[i++];a={op,a,b:product()}}return a}let a=sum();if(i!==t.length)throw Error('trailing');return a}
 const show=e=>e.op==='atom'?e.x:e.op==='neg'?'(-'+show(e.a)+')':e.op==='pow'?'('+show(e.a)+'^2)':'('+show(e.a)+' '+e.op+' '+show(e.b)+')';
 function accumulate(p,k,c){let v=(p.get(k)||0n)+c;if(v===0n)p.delete(k);else p.set(k,v)}
 function plus(a,b,sgn=1n){let p=new Map(a);for(let [k,c] of b)accumulate(p,k,c*sgn);return p}
 function times(a,b){let out=new Map();for(let [x,c] of a)for(let [y,d] of b){let v=add(vec(x),vec(y));if(v.reduce((s,x)=>s+x,0)>4)throw Error('degree');accumulate(out,key(v),c*d);if(out.size>128)throw Error('terms')}return out}
 function polynomial(e){if(e.op==='atom'){let a=zero();if(idx.has(e.x)){a[idx.get(e.x)]=1;return new Map([[key(a),1n]])}let c=BigInt(e.x);return c?new Map([[key(a),c]]):new Map()}if(e.op==='neg')return plus(new Map(),polynomial(e.a),-1n);if(e.op==='pow'){let a=polynomial(e.a);return times(a,a)}if(e.op==='*')return times(polynomial(e.a),polynomial(e.b));return plus(polynomial(e.a),polynomial(e.b),e.op==='-'?-1n:1n)}
 function term(v,c){let parts=[];if(c!==1n||v.every(x=>x===0))parts.push(c.toString());for(let i=0;i<n;i++)if(v[i])parts.push(v[i]===1?names[i]:names[i]+'^'+v[i]);return '('+parts.join('*')+')'}
 let nodes=0;function decompose(p,depth=0){if(!p.size)return[];if(++nodes>400||depth>20)return null;let bad=[...p].find(([k,c])=>c<0n||!even(vec(k)));
 if(!bad){let result=[];for(let [k,c] of p){if(c>10000n)return null;while(c>0n){let root=BigInt(Math.floor(Math.sqrt(Number(c))));result.push(term(half(vec(k)),root));c-=root*root;if(result.length>20)return null}}return result}
 const [crossKey,cross]=bad;if(cross%2n!==0n||cross===0n)return null;let target=vec(crossKey),want=cross<0n?-cross/2n:cross/2n;let diag=[...p].filter(([k,c])=>c>0n&&even(vec(k)));
 for(let i=0;i<diag.length;i++)for(let j=i+1;j<diag.length;j++){let [ka,ca]=diag[i],[kb,cb]=diag[j],va=half(vec(ka)),vb=half(vec(kb));if(key(add(va,vb))!==crossKey)continue;for(let a=1n;a*a<=ca&&a<=100n;a++){if(want%a!==0n)continue;let b=want/a;if(b*b>cb)continue;let next=new Map(p);accumulate(next,ka,-a*a);accumulate(next,kb,-b*b);accumulate(next,crossKey,-cross);let r=decompose(next,depth+1);if(r)return ['('+term(va,a)+(cross<0n?' - ':' + ')+term(vb,b)+')',...r]}}
 return null}
 let parts=m[2].split('→').map(x=>x.trim()),prem=parts.slice(0,-1),goal=parts.at(-1).split('≤').map(x=>x.trim());if(goal.length!==2)return null;
 try{let lhs=parse(goal[0]),rhs=parse(goal[1]),intro='intro '+names.concat(prem.map((_,i)=>'h'+i)).join(' ');
 if(prem.length&&lhs.op==='pow'&&rhs.op==='pow'){let a=show(lhs.a),b=show(rhs.a);return intro+'; have hn : 0 ≤ ('+b+' - '+a+')*('+b+' + '+a+') := Int.mul_nonneg (by omega) (by omega); grind'}
 if(prem.length)return null;let d=plus(polynomial(rhs),polynomial(lhs),-1n),cert=decompose(d);if(!cert)return null;return intro+'; '+cert.map((w,i)=>'have hs'+i+' := Int.sq_nonneg ('+w+' : Int)').concat(['grind']).join('; ');
 }catch{return null}
}
module.exports={composeIneq};
if(require.main===module){const fs=require('fs'),raw=JSON.parse(fs.readFileSync(process.argv[2],'utf8'));console.log(JSON.stringify(raw.map(({id,statement,split,family})=>({id,statement,split,family,generated:composeIneq(statement)}))))}
