fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn original(){assert_eq!(solve("A-B=3 B-C=4 A-C=9"),"A-B-C:7");
assert_eq!(solve("B,D|A-B=4 B-D=3 A-D=9"),"B-D:3");}