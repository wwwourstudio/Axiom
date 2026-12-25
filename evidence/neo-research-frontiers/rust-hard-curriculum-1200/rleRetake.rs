fn solve(s:&str)->String{let mut it=s.chars().peekable();let mut out=String::new();while let Some(c)=it.next(){let mut n=1;while it.peek()==Some(&c){it.next();n+=1;}out.push(c);out.push_str(&n.to_string());}out}
#[test] fn original(){assert_eq!(solve("aaabbcaaaa"),"a3b2c1a4");
assert_eq!(solve(""),"");}