fn solve(input: &str) -> String { (input.chars().eq(input.chars().rev())).to_string() }
#[test] fn original(){assert_eq!(solve("racecar"),"true");
assert_eq!(solve("rust"),"false");
assert_eq!(solve(""),"true");}