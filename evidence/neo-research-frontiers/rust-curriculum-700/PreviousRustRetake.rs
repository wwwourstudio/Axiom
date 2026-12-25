mod task0{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("5 1 5 3 1"),"1 3 5");
assert_eq!(solve("-2 -2 0"),"-2 0");
assert_eq!(solve(""),"");}}
mod task1{fn solve(input: &str) -> String { use std::collections::BTreeMap; let mut m = BTreeMap::<i64,usize>::new(); for x in input.split_whitespace().map(|x|x.parse::<i64>().unwrap()) { *m.entry(x).or_default() += 1; } m.iter().map(|(k,v)|format!("{k}:{v}")).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("4 8 4 4 8"),"4:3 8:2");
assert_eq!(solve("-1 0 -1"),"-1:2 0:1");
assert_eq!(solve(""),"");}}
mod task2{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("9 2 9 8"),"8");
assert_eq!(solve("3 3"),"none");
assert_eq!(solve("-3 -1 -2"),"-2");}}
mod task3{fn solve(input: &str) -> String { input.split_whitespace().map(|x|x.parse::<i64>().unwrap()).filter(|x|x%2==0).sum::<i64>().to_string() }
#[test] fn case_check(){assert_eq!(solve("1 2 3 4"),"6");
assert_eq!(solve("-4 0 7"),"-4");
assert_eq!(solve("1 3"),"0");}}
mod task4{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=v[n/2-1] as i128+v[n/2] as i128; if z%2==0 {(z/2).to_string()} else {format!("{}{}.5",if z<0{"-"}else{""},z.abs()/2)}} }
#[test] fn case_check(){assert_eq!(solve("8 1 4 5 12"),"5");
assert_eq!(solve("1 4"),"2.5");
assert_eq!(solve(""),"none");}}
mod task5{fn solve(input: &str) -> String { input.chars().rev().collect() }
#[test] fn case_check(){assert_eq!(solve("abc"),"cba");
assert_eq!(solve("aé東"),"東éa");
assert_eq!(solve(""),"");}}
mod task6{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("racecar"),"true");
assert_eq!(solve("rust"),"false");
assert_eq!(solve(""),"true");}}
mod task7{fn solve(input:&str)->String { use std::cmp::Reverse; use std::collections::{BTreeMap,BTreeSet,BinaryHeap}; let (endpoints,edges)=input.split_once('|').unwrap_or(("A,C",input)); let Some((start,end))=endpoints.split_once(',') else{return "invalid".into()}; let mut adj=BTreeMap::<String,Vec<(String,u64)>>::new(); for e in edges.split_whitespace(){let Some((uv,w))=e.split_once('=') else{return "invalid".into()};let Some((u,v))=uv.split_once('-') else{return "invalid".into()};let Ok(w)=w.parse::<u64>() else{return "invalid".into()};adj.entry(u.into()).or_default().push((v.into(),w));adj.entry(v.into()).or_default().push((u.into(),w));} let mut heap=BinaryHeap::new();heap.push(Reverse((0u64,vec![start.to_string()])));let mut seen=BTreeSet::new();while let Some(Reverse((cost,path)))=heap.pop(){let u=path.last().unwrap();if !seen.insert(u.clone()){continue}if u==end{return format!("{}:{cost}",path.join("-"))}for(v,w)in adj.get(u).into_iter().flatten(){if !seen.contains(v){if let Some(next)=cost.checked_add(*w){let mut p=path.clone();p.push(v.clone());heap.push(Reverse((next,p)));}}}} "none".into() }
#[test] fn case_check(){assert_eq!(solve("A-B=3 B-C=4 A-C=9"),"A-B-C:7");
assert_eq!(solve("P,S|P-Q=3 Q-S=4 P-S=10"),"P-Q-S:7");}}
mod task8{fn solve(input:&str)->String{let Ok(n)=input.trim().parse::<usize>()else{return "invalid".into()};if n>100{return "invalid".into()}let(mut a,mut b)=(0u128,1u128);let mut out=Vec::new();for _ in 0..n{out.push(a.to_string());let Some(c)=a.checked_add(b)else{return "invalid".into()};a=b;b=c;}out.join(" ")}
#[test] fn case_check(){assert_eq!(solve("6"),"0 1 1 2 3 5");}}
mod task9{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("1 2 2 3"),"1 2 2 3");
assert_eq!(solve("-4 2 2 10|-2 2 9"),"-4 -2 2 2 2 9 10");}}