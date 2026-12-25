mod old0{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x| x.parse().unwrap()).collect(); xs.iter().map(|x|x.to_string()).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("5 1 5 3 1"),"1 3 5");
assert_eq!(solve("-2 -2 0"),"-2 0");
assert_eq!(solve(""),"");}}
mod old1{fn solve(input: &str) -> String { use std::collections::BTreeMap; let mut m = BTreeMap::<i64,usize>::new(); for x in input.split_whitespace().map(|x|x.parse::<i64>().unwrap()) { *m.entry(x).or_default() += 1; } m.iter().map(|(k,v)|format!("{k}:{v}")).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("4 8 4 4 8"),"4:3 8:2");
assert_eq!(solve("-1 0 -1"),"-1:2 0:1");
assert_eq!(solve(""),"");}}
mod old2{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("9 2 9 8"),"8");
assert_eq!(solve("3 3"),"none");
assert_eq!(solve("-3 -1 -2"),"-2");}}
mod old3{fn solve(input: &str) -> String { input.split_whitespace().map(|x|x.parse::<i64>().unwrap()).filter(|x|x%2==0).sum::<i64>().to_string() }
#[test] fn case_check(){assert_eq!(solve("1 2 3 4"),"6");
assert_eq!(solve("-4 0 7"),"-4");
assert_eq!(solve("1 3"),"0");}}
mod old4{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=v[n/2-1] as i128+v[n/2] as i128; if z%2==0 {(z/2).to_string()} else {format!("{}{}.5",if z<0{"-"}else{""},z.abs()/2)}} }
#[test] fn case_check(){assert_eq!(solve("8 1 4 5 12"),"5");
assert_eq!(solve("1 4"),"2.5");
assert_eq!(solve(""),"none");}}
mod old5{fn solve(s:&str)->String{let Some((a,b))=s.split_once('|')else{return "invalid".into()};let a=a.chars().collect::<Vec<_>>();let b=b.chars().collect::<Vec<_>>();let mut prev=(0..=b.len()).collect::<Vec<_>>();for (i,x)in a.iter().enumerate(){let mut row=vec![i+1;b.len()+1];for(j,y)in b.iter().enumerate(){row[j+1]=(row[j]+1).min(prev[j+1]+1).min(prev[j]+usize::from(x!=y));}prev=row;}prev[b.len()].to_string()}
#[test] fn case_check(){assert_eq!(solve("abc"),"cba");
assert_eq!(solve("aé東"),"東éa");
assert_eq!(solve(""),"");}}
mod old6{fn solve(s:&str)->String{let Some((a,b))=s.split_once('|')else{return "invalid".into()};let a=a.chars().collect::<Vec<_>>();let b=b.chars().collect::<Vec<_>>();let mut prev=(0..=b.len()).collect::<Vec<_>>();for (i,x)in a.iter().enumerate(){let mut row=vec![i+1;b.len()+1];for(j,y)in b.iter().enumerate(){row[j+1]=(row[j]+1).min(prev[j+1]+1).min(prev[j]+usize::from(x!=y));}prev=row;}prev[b.len()].to_string()}
#[test] fn case_check(){assert_eq!(solve("racecar"),"true");
assert_eq!(solve("rust"),"false");
assert_eq!(solve(""),"true");}}
mod old7{fn solve(input:&str)->String { use std::cmp::Reverse; use std::collections::{BTreeMap,BTreeSet,BinaryHeap}; let (endpoints,edges)=input.split_once('|').unwrap_or(("A,C",input)); let Some((start,end))=endpoints.split_once(',') else{return "invalid".into()}; let mut adj=BTreeMap::<String,Vec<(String,u64)>>::new(); for e in edges.split_whitespace(){let Some((uv,w))=e.split_once('=') else{return "invalid".into()};let Some((u,v))=uv.split_once('-') else{return "invalid".into()};let Ok(w)=w.parse::<u64>() else{return "invalid".into()};adj.entry(u.into()).or_default().push((v.into(),w));adj.entry(v.into()).or_default().push((u.into(),w));} let mut heap=BinaryHeap::new();heap.push(Reverse((0u64,vec![start.to_string()])));let mut seen=BTreeSet::new();while let Some(Reverse((cost,path)))=heap.pop(){let u=path.last().unwrap();if !seen.insert(u.clone()){continue}if u==end{return format!("{}:{cost}",path.join("-"))}for(v,w)in adj.get(u).into_iter().flatten(){if !seen.contains(v){if let Some(next)=cost.checked_add(*w){let mut p=path.clone();p.push(v.clone());heap.push(Reverse((next,p)));}}}} "none".into() }
#[test] fn case_check(){assert_eq!(solve("A-B=3 B-C=4 A-C=9"),"A-B-C:7");}}
mod old8{fn solve(input:&str)->String{let Ok(n)=input.trim().parse::<usize>()else{return "invalid".into()};if n>100{return "invalid".into()}let(mut a,mut b)=(0u128,1u128);let mut out=Vec::new();for _ in 0..n{out.push(a.to_string());let Some(c)=a.checked_add(b)else{return "invalid".into()};a=b;b=c;}out.join(" ")}
#[test] fn case_check(){assert_eq!(solve("6"),"0 1 1 2 3 5");}}
mod old9{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("1 2 2 3"),"1 2 2 3");
assert_eq!(solve("-4 2 2 10|-2 2 9"),"-4 -2 2 2 2 9 10");}}
mod hard0{fn solve(input:&str)->String { use std::cmp::Reverse; use std::collections::{BTreeMap,BTreeSet,BinaryHeap}; let (endpoints,edges)=input.split_once('|').unwrap_or(("A,C",input)); let Some((start,end))=endpoints.split_once(',') else{return "invalid".into()}; let mut adj=BTreeMap::<String,Vec<(String,u64)>>::new(); for e in edges.split_whitespace(){let Some((uv,w))=e.split_once('=') else{return "invalid".into()};let Some((u,v))=uv.split_once('-') else{return "invalid".into()};let Ok(w)=w.parse::<u64>() else{return "invalid".into()};adj.entry(u.into()).or_default().push((v.into(),w));adj.entry(v.into()).or_default().push((u.into(),w));} let mut heap=BinaryHeap::new();heap.push(Reverse((0u64,vec![start.to_string()])));let mut seen=BTreeSet::new();while let Some(Reverse((cost,path)))=heap.pop(){let u=path.last().unwrap();if !seen.insert(u.clone()){continue}if u==end{return format!("{}:{cost}",path.join("-"))}for(v,w)in adj.get(u).into_iter().flatten(){if !seen.contains(v){if let Some(next)=cost.checked_add(*w){let mut p=path.clone();p.push(v.clone());heap.push(Reverse((next,p)));}}}} "none".into() }
#[test] fn case_check(){assert_eq!(solve("A,F|A-B=3 B-C=2 C-D=4 D-F=1 A-F=20 A-E=5 E-F=7"),"A-B-C-D-F:10");
assert_eq!(solve("P,Z|P-Q=3 X-Z=4"),"none");
assert_eq!(solve("S,S|"),"S:0");}}
mod hard1{fn solve(s:&str)->String{use std::collections::HashMap;let mut seen=HashMap::new();let(mut left,mut best)=(0usize,0usize);for (j,c)in s.chars().enumerate(){if let Some(i)=seen.insert(c,j){left=left.max(i+1);}best=best.max(j-left+1);}best.to_string()}
#[test] fn case_check(){assert_eq!(solve("9223372036854775806 9223372036854775807"),"9223372036854775806.5");
assert_eq!(solve("-3 -2"),"-2.5");
assert_eq!(solve("-9223372036854775808 9223372036854775807"),"-0.5");}}
mod hard2{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("-9 -1 -1 7|-8 -1 6"),"-9 -8 -1 -1 -1 6 7");
assert_eq!(solve("|1 2 2"),"1 2 2");
assert_eq!(solve("|"),"");}}
mod hard3{fn solve(input:&str)->String{let Ok(n)=input.trim().parse::<usize>()else{return "invalid".into()};if n>100{return "invalid".into()}let(mut a,mut b)=(0u128,1u128);let mut out=Vec::new();for _ in 0..n{out.push(a.to_string());let Some(c)=a.checked_add(b)else{return "invalid".into()};a=b;b=c;}out.join(" ")}
#[test] fn case_check(){assert_eq!(solve("0"),"");
assert_eq!(solve("10"),"0 1 1 2 3 5 8 13 21 34");
assert_eq!(solve("101"),"invalid");}}
mod hard4{fn solve(input:&str)->String{use std::collections::{BTreeMap,BTreeSet};let mut adj=BTreeMap::<String,BTreeSet<String>>::new();let mut indeg=BTreeMap::<String,usize>::new();for edge in input.split_whitespace(){let Some((u,v))=edge.split_once('>')else{return "invalid".into()};indeg.entry(u.into()).or_insert(0);indeg.entry(v.into()).or_insert(0);if adj.entry(u.into()).or_default().insert(v.into()){*indeg.get_mut(v).unwrap()+=1;}}let mut ready:BTreeSet<String>=indeg.iter().filter(|(_,d)|**d==0).map(|(k,_)|k.clone()).collect();let mut order=Vec::new();while let Some(u)=ready.pop_first(){for v in adj.get(&u).into_iter().flatten(){let d=indeg.get_mut(v).unwrap();*d-=1;if *d==0{ready.insert(v.clone());}}order.push(u);}if order.len()!=indeg.len(){"cycle".into()}else{order.join(" ")}}
#[test] fn case_check(){assert_eq!(solve("A>B A>C B>D C>D"),"A B C D");
assert_eq!(solve("B>A A>B"),"cycle");}}
mod hard5{fn solve(s:&str)->String{let mut stack=Vec::new();for c in s.chars(){match c{'('| '['|'{' => stack.push(c),')' => if stack.pop()!=Some('('){return "false".into()},']'=>if stack.pop()!=Some('['){return "false".into()},'}'=>if stack.pop()!=Some('{'){return "false".into()},_=>return "false".into()}}stack.is_empty().to_string()}
#[test] fn case_check(){assert_eq!(solve("([{}])"),"true");
assert_eq!(solve("([)]"),"false");
assert_eq!(solve(""),"true");}}
mod hard6{fn solve(s:&str)->String{use std::collections::{BTreeMap,VecDeque};let (cap,cmds)=if let Some(rest)=s.strip_prefix("cap="){let Some((n,c))=rest.split_once(';')else{return "invalid".into()};let Ok(n)=n.parse::<usize>()else{return "invalid".into()};(n,c)}else{(2,s)};let mut m=BTreeMap::<String,String>::new();let mut q=VecDeque::<String>::new();let mut out=Vec::new();for cmd in cmds.split(';'){let v=cmd.split_whitespace().collect::<Vec<_>>();match v.as_slice(){["put",k,x]=>{if cap==0{continue}q.retain(|p|p!=k);m.insert(k.to_string(),x.to_string());q.push_back(k.to_string());if q.len()>cap{m.remove(&q.pop_front().unwrap());}},["get",k]=>{if let Some(x)=m.get(*k){out.push(x.clone());q.retain(|p|p!=k);q.push_back(k.to_string());}else{out.push("none".into())}},_=>return "invalid".into()}}out.join(" ")}
#[test] fn case_check(){assert_eq!(solve("put a 1;put b 2;get a;put c 3;get b;get c"),"1 none 3");}}
mod hard7{fn solve(s:&str)->String{use std::collections::HashMap;let mut seen=HashMap::new();let(mut left,mut best)=(0usize,0usize);for (j,c)in s.chars().enumerate(){if let Some(i)=seen.insert(c,j){left=left.max(i+1);}best=best.max(j-left+1);}best.to_string()}
#[test] fn case_check(){assert_eq!(solve("abcabcbb"),"3");
assert_eq!(solve("bbbbb"),"1");
assert_eq!(solve(""),"0");}}
mod hard8{fn solve(s:&str)->String{let Some((t,x))=s.split_once('|')else{return "invalid".into()};let Ok(t)=t.parse::<i64>()else{return "invalid".into()};let Ok(v)=x.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>()else{return "invalid".into()};for i in 0..v.len(){for j in i+1..v.len(){if v[i].checked_add(v[j])==Some(t){return format!("{i} {j}")}}}"none".into()}
#[test] fn case_check(){assert_eq!(solve("9|2 7 11 15"),"0 1");
assert_eq!(solve("6|3 3"),"0 1");
assert_eq!(solve("4|1 2"),"none");}}
mod hard9{fn solve(s:&str)->String{let mut it=s.chars().peekable();let mut out=String::new();while let Some(c)=it.next(){let mut n=1;while it.peek()==Some(&c){it.next();n+=1;}out.push(c);out.push_str(&n.to_string());}out}
#[test] fn case_check(){assert_eq!(solve("aaabbcaaaa"),"a3b2c1a4");
assert_eq!(solve(""),"");}}
mod hard10{fn solve(s:&str)->String{let mut v=Vec::<(i64,i64)>::new();for x in s.split_whitespace(){let Some((a,b))=x.split_once('-')else{return "invalid".into()};let (Ok(a),Ok(b))=(a.parse::<i64>(),b.parse::<i64>())else{return "invalid".into()};if a>b{return "invalid".into()}v.push((a,b));}v.sort_unstable();let mut out=Vec::<(i64,i64)>::new();for(a,b)in v{if let Some((_,end))=out.last_mut(){if a<=*end{*end=(*end).max(b);continue}}out.push((a,b));}out.iter().map(|(a,b)|format!("{a}-{b}")).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("1-3 2-6 8-10 9-12"),"1-6 8-12");
assert_eq!(solve("1-2 4-5"),"1-2 4-5");}}
mod hard11{fn solve(s:&str)->String{let Some((a,b))=s.split_once('|')else{return "invalid".into()};let a=a.chars().collect::<Vec<_>>();let b=b.chars().collect::<Vec<_>>();let mut prev=(0..=b.len()).collect::<Vec<_>>();for (i,x)in a.iter().enumerate(){let mut row=vec![i+1;b.len()+1];for(j,y)in b.iter().enumerate(){row[j+1]=(row[j]+1).min(prev[j+1]+1).min(prev[j]+usize::from(x!=y));}prev=row;}prev[b.len()].to_string()}
#[test] fn case_check(){assert_eq!(solve("kitten|sitting"),"3");
assert_eq!(solve("|abc"),"3");
assert_eq!(solve("same|same"),"0");}}