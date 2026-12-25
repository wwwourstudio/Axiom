fn solve(s:&str)->String{let mut stack=Vec::new();for c in s.chars(){match c{'('| '['|'{' => stack.push(c),')' => if stack.pop()!=Some('('){return "false".into()},']'=>if stack.pop()!=Some('['){return "false".into()},'}'=>if stack.pop()!=Some('{'){return "false".into()},_=>return "false".into()}}stack.is_empty().to_string()}
#[test] fn original(){assert_eq!(solve("([{}])"),"true");
assert_eq!(solve("([)]"),"false");
assert_eq!(solve(""),"true");}