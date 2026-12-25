fn solve(s:&str)->String{let Some((t,x))=s.split_once('|')else{return "invalid".into()};let Ok(t)=t.parse::<i64>()else{return "invalid".into()};let Ok(v)=x.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>()else{return "invalid".into()};for i in 0..v.len(){for j in i+1..v.len(){if v[i].checked_add(v[j])==Some(t){return format!("{i} {j}")}}}"none".into()}
#[test] fn original(){assert_eq!(solve("9|2 7 11 15"),"0 1");
assert_eq!(solve("6|3 3"),"0 1");
assert_eq!(solve("4|1 2"),"none");}