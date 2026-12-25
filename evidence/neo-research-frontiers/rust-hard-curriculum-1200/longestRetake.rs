fn solve(s:&str)->String{use std::collections::HashMap;let mut seen=HashMap::new();let(mut left,mut best)=(0usize,0usize);for (j,c)in s.chars().enumerate(){if let Some(i)=seen.insert(c,j){left=left.max(i+1);}best=best.max(j-left+1);}best.to_string()}
#[test] fn original(){assert_eq!(solve("abcabcbb"),"3");
assert_eq!(solve("bbbbb"),"1");
assert_eq!(solve(""),"0");}