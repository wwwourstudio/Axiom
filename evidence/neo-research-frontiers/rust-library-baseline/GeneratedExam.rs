mod task0 {
fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x| x.parse().unwrap()).collect(); xs.iter().map(|x|x.to_string()).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("5 1 5 3 1"),"1 3 5");
assert_eq!(solve("-2 -2 0"),"-2 0");
assert_eq!(solve(""),"");}
}
mod task1 {
fn solve(input: &str) -> String { use std::collections::BTreeMap; let mut m = BTreeMap::<i64,usize>::new(); for x in input.split_whitespace().map(|x|x.parse::<i64>().unwrap()) { *m.entry(x).or_default() += 1; } m.iter().map(|(k,v)|format!("{k}:{v}")).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("4 8 4 4 8"),"4:3 8:2");
assert_eq!(solve("-1 0 -1"),"-1:2 0:1");
assert_eq!(solve(""),"");}
}
mod task2 {
fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("9 2 9 8"),"8");
assert_eq!(solve("3 3"),"none");
assert_eq!(solve("-3 -1 -2"),"-2");}
}
mod task3 {
fn solve(input: &str) -> String { input.split_whitespace().map(|x|x.parse::<i64>().unwrap()).filter(|x|x%2==0).sum::<i64>().to_string() }
#[test] fn case_check(){assert_eq!(solve("1 2 3 4"),"6");
assert_eq!(solve("-4 0 7"),"-4");
assert_eq!(solve("1 3"),"0");}
}
mod task4 {
fn solve(input: &str) -> String { use std::collections::BTreeMap; let mut m = BTreeMap::<i64,usize>::new(); for x in input.split_whitespace().map(|x|x.parse::<i64>().unwrap()) { *m.entry(x).or_default() += 1; } m.iter().map(|(k,v)|format!("{k}:{v}")).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("8 1 4 5 12"),"5");
assert_eq!(solve("1 4"),"2.5");
assert_eq!(solve(""),"none");}
}
mod task5 {
fn solve(input: &str) -> String { input.chars().rev().collect() }
#[test] fn case_check(){assert_eq!(solve("abc"),"cba");
assert_eq!(solve("aé東"),"東éa");
assert_eq!(solve(""),"");}
}
mod task6 {
fn solve(input: &str) -> String { input.chars().rev().collect() }
#[test] fn case_check(){assert_eq!(solve("racecar"),"true");
assert_eq!(solve("rust"),"false");
assert_eq!(solve(""),"true");}
}
mod task7 {
fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x|x.parse().unwrap()).collect(); xs.iter().rev().nth(1).map(|x|x.to_string()).unwrap_or_else(||"none".into()) }
#[test] fn case_check(){assert_eq!(solve("A-B=3 B-C=4 A-C=9"),"A-B-C:7");}
}
mod task8 {
fn solve(input: &str) -> String { use std::collections::BTreeMap; let mut m = BTreeMap::<i64,usize>::new(); for x in input.split_whitespace().map(|x|x.parse::<i64>().unwrap()) { *m.entry(x).or_default() += 1; } m.iter().map(|(k,v)|format!("{k}:{v}")).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("6"),"0 1 1 2 3 5");}
}
mod task9 {
fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x| x.parse().unwrap()).collect(); xs.iter().map(|x|x.to_string()).collect::<Vec<_>>().join(" ") }
#[test] fn case_check(){assert_eq!(solve("1 2 2 3"),"1 2 2 3");}
}