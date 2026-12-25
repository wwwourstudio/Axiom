mod before0{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x| x.parse().unwrap()).collect(); xs.iter().map(|x|x.to_string()).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("14 2 14 -5 2 0"),"-5 0 2 14");}}
mod before1{fn solve(input: &str) -> String { use std::collections::BTreeMap; let mut m = BTreeMap::<i64,usize>::new(); for x in input.split_whitespace().map(|x|x.parse::<i64>().unwrap()) { *m.entry(x).or_default() += 1; } m.iter().map(|(k,v)|format!("{k}:{v}")).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("7 -2 7 4 -2 -2"),"-2:3 4:1 7:2");}}
mod before2{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("100 100 -4 32 32"),"32");}}
mod before3{fn solve(input: &str) -> String { input.split_whitespace().map(|x|x.parse::<i64>().unwrap()).filter(|x|x%2==0).sum::<i64>().to_string() }
#[test] fn case_check(){assert_eq!(solve("-8 -3 12 5 6"),"10");}}
mod before4{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=(v[n/2-1] as i128+v[n/2] as i128); if z%2==0 {(z/2).to_string()} else {format!("{:.1}",z as f64/2.0)}} }
#[test] fn case_check(){assert_eq!(solve("20 -6 3 7"),"5");
assert_eq!(solve("-4 -1"),"-2.5");}}
mod before5{fn solve(input: &str) -> String { input.chars().rev().collect() }
#[test] fn case_check(){assert_eq!(solve("🌱éRust"),"tsuRé🌱");}}
mod before6{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("été"),"true");
assert_eq!(solve("rustacean"),"false");}}
mod before7{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("X,Z|X-Y=2 Y-Z=8 X-W=3 W-Z=1 X-Z=12"),"X-W-Z:4");}}
mod before8{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("8"),"0 1 1 2 3 5 8 13");}}
mod before9{fn solve(input: &str) -> String { use std::collections::BTreeMap; let mut m = BTreeMap::<i64,usize>::new(); for x in input.split_whitespace().map(|x|x.parse::<i64>().unwrap()) { *m.entry(x).or_default() += 1; } m.iter().map(|(k,v)|format!("{k}:{v}")).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("-10 3 9|3 4 9 11"),"-10 3 3 4 9 9 11");}}
mod before10{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("W>X W>Y Y>Z X>Z"),"W X Y Z");
assert_eq!(solve("Q>R R>S S>Q"),"cycle");}}
mod before11{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("{[()()]()}"),"true");
assert_eq!(solve("{[(])}"),"false");}}
mod before12{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=(v[n/2-1] as i128+v[n/2] as i128); if z%2==0 {(z/2).to_string()} else {format!("{:.1}",z as f64/2.0)}} }
#[test] fn case_check(){assert_eq!(solve("cap=2;put x 7;put y 8;get x;put z 9;get y;get x;get z"),"7 none 7 9");}}
mod before13{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("aé東aé"),"3");
assert_eq!(solve("abcaef"),"5");}}
mod before14{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("-1|8 -6 5 -9"),"0 3");}}
mod before15{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("éééxxé"),"é3x2é1");}}
mod before16{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("4-9 1-5 13-15 15-18"),"1-9 13-18");}}
mod before17{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("flaw|lawn"),"2");
assert_eq!(solve("é|e"),"1");}}
mod after0{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x| x.parse().unwrap()).collect(); xs.iter().map(|x|x.to_string()).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("14 2 14 -5 2 0"),"-5 0 2 14");}}
mod after1{fn solve(s:&str)->String{let mut it=s.chars().peekable();let mut out=String::new();while let Some(c)=it.next(){let mut n=1;while it.peek()==Some(&c){it.next();n+=1;}out.push(c);out.push_str(&n.to_string());}out}
#[test] fn case_check(){assert_eq!(solve("7 -2 7 4 -2 -2"),"-2:3 4:1 7:2");}}
mod after2{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("100 100 -4 32 32"),"32");}}
mod after3{fn solve(input: &str) -> String { input.chars().rev().collect() }
#[test] fn case_check(){assert_eq!(solve("-8 -3 12 5 6"),"10");}}
mod after4{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=v[n/2-1] as i128+v[n/2] as i128; if z%2==0 {(z/2).to_string()} else {format!("{}{}.5",if z<0{"-"}else{""},z.abs()/2)}} }
#[test] fn case_check(){assert_eq!(solve("20 -6 3 7"),"5");
assert_eq!(solve("-4 -1"),"-2.5");}}
mod after5{fn solve(input: &str) -> String { input.chars().rev().collect() }
#[test] fn case_check(){assert_eq!(solve("🌱éRust"),"tsuRé🌱");}}
mod after6{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("été"),"true");
assert_eq!(solve("rustacean"),"false");}}
mod after7{fn solve(input:&str)->String { use std::cmp::Reverse; use std::collections::{BTreeMap,BTreeSet,BinaryHeap}; let (endpoints,edges)=input.split_once('|').unwrap_or(("A,C",input)); let Some((start,end))=endpoints.split_once(',') else{return "invalid".into()}; let mut adj=BTreeMap::<String,Vec<(String,u64)>>::new(); for e in edges.split_whitespace(){let Some((uv,w))=e.split_once('=') else{return "invalid".into()};let Some((u,v))=uv.split_once('-') else{return "invalid".into()};let Ok(w)=w.parse::<u64>() else{return "invalid".into()};adj.entry(u.into()).or_default().push((v.into(),w));adj.entry(v.into()).or_default().push((u.into(),w));} let mut heap=BinaryHeap::new();heap.push(Reverse((0u64,vec![start.to_string()])));let mut seen=BTreeSet::new();while let Some(Reverse((cost,path)))=heap.pop(){let u=path.last().unwrap();if !seen.insert(u.clone()){continue}if u==end{return format!("{}:{cost}",path.join("-"))}for(v,w)in adj.get(u).into_iter().flatten(){if !seen.contains(v){if let Some(next)=cost.checked_add(*w){let mut p=path.clone();p.push(v.clone());heap.push(Reverse((next,p)));}}}} "none".into() }
#[test] fn case_check(){assert_eq!(solve("X,Z|X-Y=2 Y-Z=8 X-W=3 W-Z=1 X-Z=12"),"X-W-Z:4");}}
mod after8{fn solve(input:&str)->String{let Ok(n)=input.trim().parse::<usize>()else{return "invalid".into()};if n>100{return "invalid".into()}let(mut a,mut b)=(0u128,1u128);let mut out=Vec::new();for _ in 0..n{out.push(a.to_string());let Some(c)=a.checked_add(b)else{return "invalid".into()};a=b;b=c;}out.join(" ")}
#[test] fn case_check(){assert_eq!(solve("8"),"0 1 1 2 3 5 8 13");}}
mod after9{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("-10 3 9|3 4 9 11"),"-10 3 3 4 9 9 11");}}
mod after10{fn solve(input:&str)->String{use std::collections::{BTreeMap,BTreeSet};let mut adj=BTreeMap::<String,BTreeSet<String>>::new();let mut indeg=BTreeMap::<String,usize>::new();for edge in input.split_whitespace(){let Some((u,v))=edge.split_once('>')else{return "invalid".into()};indeg.entry(u.into()).or_insert(0);indeg.entry(v.into()).or_insert(0);if adj.entry(u.into()).or_default().insert(v.into()){*indeg.get_mut(v).unwrap()+=1;}}let mut ready:BTreeSet<String>=indeg.iter().filter(|(_,d)|**d==0).map(|(k,_)|k.clone()).collect();let mut order=Vec::new();while let Some(u)=ready.pop_first(){for v in adj.get(&u).into_iter().flatten(){let d=indeg.get_mut(v).unwrap();*d-=1;if *d==0{ready.insert(v.clone());}}order.push(u);}if order.len()!=indeg.len(){"cycle".into()}else{order.join(" ")}}
#[test] fn case_check(){assert_eq!(solve("W>X W>Y Y>Z X>Z"),"W X Y Z");
assert_eq!(solve("Q>R R>S S>Q"),"cycle");}}
mod after11{fn solve(s:&str)->String{let mut stack=Vec::new();for c in s.chars(){match c{'('| '['|'{' => stack.push(c),')' => if stack.pop()!=Some('('){return "false".into()},']'=>if stack.pop()!=Some('['){return "false".into()},'}'=>if stack.pop()!=Some('{'){return "false".into()},_=>return "false".into()}}stack.is_empty().to_string()}
#[test] fn case_check(){assert_eq!(solve("{[()()]()}"),"true");
assert_eq!(solve("{[(])}"),"false");}}
mod after12{fn solve(s:&str)->String{use std::collections::{BTreeMap,VecDeque};let (cap,cmds)=if let Some(rest)=s.strip_prefix("cap="){let Some((n,c))=rest.split_once(';')else{return "invalid".into()};let Ok(n)=n.parse::<usize>()else{return "invalid".into()};(n,c)}else{(2,s)};let mut m=BTreeMap::<String,String>::new();let mut q=VecDeque::<String>::new();let mut out=Vec::new();for cmd in cmds.split(';'){let v=cmd.split_whitespace().collect::<Vec<_>>();match v.as_slice(){["put",k,x]=>{if cap==0{continue}q.retain(|p|p!=k);m.insert(k.to_string(),x.to_string());q.push_back(k.to_string());if q.len()>cap{m.remove(&q.pop_front().unwrap());}},["get",k]=>{if let Some(x)=m.get(*k){out.push(x.clone());q.retain(|p|p!=k);q.push_back(k.to_string());}else{out.push("none".into())}},_=>return "invalid".into()}}out.join(" ")}
#[test] fn case_check(){assert_eq!(solve("cap=2;put x 7;put y 8;get x;put z 9;get y;get x;get z"),"7 none 7 9");}}
mod after13{fn solve(input:&str)->String { use std::cmp::Reverse; use std::collections::{BTreeMap,BTreeSet,BinaryHeap}; let (endpoints,edges)=input.split_once('|').unwrap_or(("A,C",input)); let Some((start,end))=endpoints.split_once(',') else{return "invalid".into()}; let mut adj=BTreeMap::<String,Vec<(String,u64)>>::new(); for e in edges.split_whitespace(){let Some((uv,w))=e.split_once('=') else{return "invalid".into()};let Some((u,v))=uv.split_once('-') else{return "invalid".into()};let Ok(w)=w.parse::<u64>() else{return "invalid".into()};adj.entry(u.into()).or_default().push((v.into(),w));adj.entry(v.into()).or_default().push((u.into(),w));} let mut heap=BinaryHeap::new();heap.push(Reverse((0u64,vec![start.to_string()])));let mut seen=BTreeSet::new();while let Some(Reverse((cost,path)))=heap.pop(){let u=path.last().unwrap();if !seen.insert(u.clone()){continue}if u==end{return format!("{}:{cost}",path.join("-"))}for(v,w)in adj.get(u).into_iter().flatten(){if !seen.contains(v){if let Some(next)=cost.checked_add(*w){let mut p=path.clone();p.push(v.clone());heap.push(Reverse((next,p)));}}}} "none".into() }
#[test] fn case_check(){assert_eq!(solve("aé東aé"),"3");
assert_eq!(solve("abcaef"),"5");}}
mod after14{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("-1|8 -6 5 -9"),"0 3");}}
mod after15{fn solve(s:&str)->String{let mut it=s.chars().peekable();let mut out=String::new();while let Some(c)=it.next(){let mut n=1;while it.peek()==Some(&c){it.next();n+=1;}out.push(c);out.push_str(&n.to_string());}out}
#[test] fn case_check(){assert_eq!(solve("éééxxé"),"é3x2é1");}}
mod after16{fn solve(s:&str)->String{let mut v=Vec::<(i64,i64)>::new();for x in s.split_whitespace(){let Some((a,b))=x.split_once('-')else{return "invalid".into()};let (Ok(a),Ok(b))=(a.parse::<i64>(),b.parse::<i64>())else{return "invalid".into()};if a>b{return "invalid".into()}v.push((a,b));}v.sort_unstable();let mut out=Vec::<(i64,i64)>::new();for(a,b)in v{if let Some((_,end))=out.last_mut(){if a<=*end{*end=(*end).max(b);continue}}out.push((a,b));}out.iter().map(|(a,b)|format!("{a}-{b}")).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("4-9 1-5 13-15 15-18"),"1-9 13-18");}}
mod after17{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("flaw|lawn"),"2");
assert_eq!(solve("é|e"),"1");}}