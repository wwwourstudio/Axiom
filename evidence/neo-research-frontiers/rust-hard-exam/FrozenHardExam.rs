mod hard0{fn solve(input:&str)->String { use std::cmp::Reverse; use std::collections::{BTreeMap,BTreeSet,BinaryHeap}; let (endpoints,edges)=input.split_once('|').unwrap_or(("A,C",input)); let Some((start,end))=endpoints.split_once(',') else{return "invalid".into()}; let mut adj=BTreeMap::<String,Vec<(String,u64)>>::new(); for e in edges.split_whitespace(){let Some((uv,w))=e.split_once('=') else{return "invalid".into()};let Some((u,v))=uv.split_once('-') else{return "invalid".into()};let Ok(w)=w.parse::<u64>() else{return "invalid".into()};adj.entry(u.into()).or_default().push((v.into(),w));adj.entry(v.into()).or_default().push((u.into(),w));} let mut heap=BinaryHeap::new();heap.push(Reverse((0u64,vec![start.to_string()])));let mut seen=BTreeSet::new();while let Some(Reverse((cost,path)))=heap.pop(){let u=path.last().unwrap();if !seen.insert(u.clone()){continue}if u==end{return format!("{}:{cost}",path.join("-"))}for(v,w)in adj.get(u).into_iter().flatten(){if !seen.contains(v){if let Some(next)=cost.checked_add(*w){let mut p=path.clone();p.push(v.clone());heap.push(Reverse((next,p)));}}}} "none".into() }
#[test] fn case_check(){assert_eq!(solve("A,F|A-B=3 B-C=2 C-D=4 D-F=1 A-F=20 A-E=5 E-F=7"),"A-B-C-D-F:10");
assert_eq!(solve("P,Z|P-Q=3 X-Z=4"),"none");
assert_eq!(solve("S,S|"),"S:0");}}
mod hard1{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=v[n/2-1] as i128+v[n/2] as i128; if z%2==0 {(z/2).to_string()} else {format!("{}{}.5",if z<0{"-"}else{""},z.abs()/2)}} }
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
mod hard4{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=v[n/2-1] as i128+v[n/2] as i128; if z%2==0 {(z/2).to_string()} else {format!("{}{}.5",if z<0{"-"}else{""},z.abs()/2)}} }
#[test] fn case_check(){assert_eq!(solve("A>B A>C B>D C>D"),"A B C D");
assert_eq!(solve("B>A A>B"),"cycle");}}
mod hard5{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("([{}])"),"true");
assert_eq!(solve("([)]"),"false");
assert_eq!(solve(""),"true");}}
mod hard6{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x| x.parse().unwrap()).collect(); xs.iter().map(|x|x.to_string()).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("put a 1;put b 2;get a;put c 3;get b;get c"),"1 none 3");}}
mod hard7{fn solve(input:&str)->String { use std::cmp::Reverse; use std::collections::{BTreeMap,BTreeSet,BinaryHeap}; let (endpoints,edges)=input.split_once('|').unwrap_or(("A,C",input)); let Some((start,end))=endpoints.split_once(',') else{return "invalid".into()}; let mut adj=BTreeMap::<String,Vec<(String,u64)>>::new(); for e in edges.split_whitespace(){let Some((uv,w))=e.split_once('=') else{return "invalid".into()};let Some((u,v))=uv.split_once('-') else{return "invalid".into()};let Ok(w)=w.parse::<u64>() else{return "invalid".into()};adj.entry(u.into()).or_default().push((v.into(),w));adj.entry(v.into()).or_default().push((u.into(),w));} let mut heap=BinaryHeap::new();heap.push(Reverse((0u64,vec![start.to_string()])));let mut seen=BTreeSet::new();while let Some(Reverse((cost,path)))=heap.pop(){let u=path.last().unwrap();if !seen.insert(u.clone()){continue}if u==end{return format!("{}:{cost}",path.join("-"))}for(v,w)in adj.get(u).into_iter().flatten(){if !seen.contains(v){if let Some(next)=cost.checked_add(*w){let mut p=path.clone();p.push(v.clone());heap.push(Reverse((next,p)));}}}} "none".into() }
#[test] fn case_check(){assert_eq!(solve("abcabcbb"),"3");
assert_eq!(solve("bbbbb"),"1");
assert_eq!(solve(""),"0");}}
mod hard8{fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=v[n/2-1] as i128+v[n/2] as i128; if z%2==0 {(z/2).to_string()} else {format!("{}{}.5",if z<0{"-"}else{""},z.abs()/2)}} }
#[test] fn case_check(){assert_eq!(solve("9|2 7 11 15"),"0 1");
assert_eq!(solve("6|3 3"),"0 1");
assert_eq!(solve("4|1 2"),"none");}}
mod hard9{fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn case_check(){assert_eq!(solve("aaabbcaaaa"),"a3b2c1a4");
assert_eq!(solve(""),"");}}
mod hard10{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("1-3 2-6 8-10 9-12"),"1-6 8-12");
assert_eq!(solve("1-2 4-5"),"1-2 4-5");}}
mod hard11{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn case_check(){assert_eq!(solve("kitten|sitting"),"3");
assert_eq!(solve("|abc"),"3");
assert_eq!(solve("same|same"),"0");}}