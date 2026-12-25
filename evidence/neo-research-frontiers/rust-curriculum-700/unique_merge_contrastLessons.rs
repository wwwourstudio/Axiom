mod unique{fn solve(input: &str) -> String { use std::collections::BTreeSet; let xs: BTreeSet<i64> = input.split_whitespace().map(|x| x.parse().unwrap()).collect(); xs.iter().map(|x|x.to_string()).collect::<Vec<_>>().join(" ") }
#[test] fn lesson_0(){assert_eq!(solve("-6 1 -5 2 -4 3 -3 4"),"-6 -5 -4 -3 1 2 3 4");}
#[test] fn lesson_1(){assert_eq!(solve("-3 4 -2 5 -1 6 0 -6"),"-6 -3 -2 -1 0 4 5 6");}
#[test] fn lesson_2(){assert_eq!(solve("0 -6 1 -5 2 -4 3 -3"),"-6 -5 -4 -3 0 1 2 3");}
#[test] fn lesson_3(){assert_eq!(solve("3 -3 4 -2 5 -1 6 0"),"-3 -2 -1 0 3 4 5 6");}
#[test] fn lesson_4(){assert_eq!(solve("6 0 -6 1 -5 2 -4 3"),"-6 -5 -4 0 1 2 3 6");}
#[test] fn lesson_5(){assert_eq!(solve("-4 3 -3 4 -2 5 -1 6"),"-4 -3 -2 -1 3 4 5 6");}
#[test] fn lesson_6(){assert_eq!(solve("-1 6 0 -6 1 -5 2 -4"),"-6 -5 -4 -1 0 1 2 6");}
#[test] fn lesson_7(){assert_eq!(solve("2 -4 3 -3 4 -2 5 -1"),"-4 -3 -2 -1 2 3 4 5");}
#[test] fn lesson_8(){assert_eq!(solve("5 -1 6 0 -6 1 -5 2"),"-6 -5 -1 0 1 2 5 6");}
#[test] fn lesson_9(){assert_eq!(solve("-5 2 -4 3 -3 4 -2 5"),"-5 -4 -3 -2 2 3 4 5");}
#[test] fn lesson_10(){assert_eq!(solve("-2 5 -1 6 0 -6 1 -5"),"-6 -5 -2 -1 0 1 5 6");}
#[test] fn lesson_11(){assert_eq!(solve("1 -5 2 -4 3 -3 4 -2"),"-5 -4 -3 -2 1 2 3 4");}
#[test] fn lesson_12(){assert_eq!(solve("4 -2 5 -1 6 0 -6 1"),"-6 -2 -1 0 1 4 5 6");}
#[test] fn lesson_13(){assert_eq!(solve("-6 1 -5 2 -4 3 -3 4"),"-6 -5 -4 -3 1 2 3 4");}
#[test] fn lesson_14(){assert_eq!(solve("-3 4 -2 5 -1 6 0 -6"),"-6 -3 -2 -1 0 4 5 6");}
#[test] fn lesson_15(){assert_eq!(solve("0 -6 1 -5 2 -4 3 -3"),"-6 -5 -4 -3 0 1 2 3");}
#[test] fn lesson_16(){assert_eq!(solve("3 -3 4 -2 5 -1 6 0"),"-3 -2 -1 0 3 4 5 6");}
#[test] fn lesson_17(){assert_eq!(solve("6 0 -6 1 -5 2 -4 3"),"-6 -5 -4 0 1 2 3 6");}
#[test] fn lesson_18(){assert_eq!(solve("-4 3 -3 4 -2 5 -1 6"),"-4 -3 -2 -1 3 4 5 6");}
#[test] fn lesson_19(){assert_eq!(solve("-1 6 0 -6 1 -5 2 -4"),"-6 -5 -4 -1 0 1 2 6");}
#[test] fn lesson_20(){assert_eq!(solve("2 -4 3 -3 4 -2 5 -1"),"-4 -3 -2 -1 2 3 4 5");}
#[test] fn lesson_21(){assert_eq!(solve("5 -1 6 0 -6 1 -5 2"),"-6 -5 -1 0 1 2 5 6");}
#[test] fn lesson_22(){assert_eq!(solve("-5 2 -4 3 -3 4 -2 5"),"-5 -4 -3 -2 2 3 4 5");}
#[test] fn lesson_23(){assert_eq!(solve("-2 5 -1 6 0 -6 1 -5"),"-6 -5 -2 -1 0 1 5 6");}
#[test] fn lesson_24(){assert_eq!(solve("1 -5 2 -4 3 -3 4 -2"),"-5 -4 -3 -2 1 2 3 4");}
#[test] fn lesson_25(){assert_eq!(solve("4 -2 5 -1 6 0 -6 1"),"-6 -2 -1 0 1 4 5 6");}
#[test] fn lesson_26(){assert_eq!(solve("-6 1 -5 2 -4 3 -3 4"),"-6 -5 -4 -3 1 2 3 4");}
#[test] fn lesson_27(){assert_eq!(solve("-3 4 -2 5 -1 6 0 -6"),"-6 -3 -2 -1 0 4 5 6");}
#[test] fn lesson_28(){assert_eq!(solve("0 -6 1 -5 2 -4 3 -3"),"-6 -5 -4 -3 0 1 2 3");}
#[test] fn lesson_29(){assert_eq!(solve("3 -3 4 -2 5 -1 6 0"),"-3 -2 -1 0 3 4 5 6");}
#[test] fn lesson_30(){assert_eq!(solve("6 0 -6 1 -5 2 -4 3"),"-6 -5 -4 0 1 2 3 6");}
#[test] fn lesson_31(){assert_eq!(solve("-4 3 -3 4 -2 5 -1 6"),"-4 -3 -2 -1 3 4 5 6");}
#[test] fn lesson_32(){assert_eq!(solve("-1 6 0 -6 1 -5 2 -4"),"-6 -5 -4 -1 0 1 2 6");}
#[test] fn lesson_33(){assert_eq!(solve("2 -4 3 -3 4 -2 5 -1"),"-4 -3 -2 -1 2 3 4 5");}
#[test] fn lesson_34(){assert_eq!(solve("5 -1 6 0 -6 1 -5 2"),"-6 -5 -1 0 1 2 5 6");}
#[test] fn lesson_35(){assert_eq!(solve("-5 2 -4 3 -3 4 -2 5"),"-5 -4 -3 -2 2 3 4 5");}
#[test] fn lesson_36(){assert_eq!(solve("-2 5 -1 6 0 -6 1 -5"),"-6 -5 -2 -1 0 1 5 6");}
#[test] fn lesson_37(){assert_eq!(solve("1 -5 2 -4 3 -3 4 -2"),"-5 -4 -3 -2 1 2 3 4");}
#[test] fn lesson_38(){assert_eq!(solve("4 -2 5 -1 6 0 -6 1"),"-6 -2 -1 0 1 4 5 6");}
#[test] fn lesson_39(){assert_eq!(solve("-6 1 -5 2 -4 3 -3 4"),"-6 -5 -4 -3 1 2 3 4");}
#[test] fn lesson_40(){assert_eq!(solve("-3 4 -2 5 -1 6 0 -6"),"-6 -3 -2 -1 0 4 5 6");}
#[test] fn lesson_41(){assert_eq!(solve("0 -6 1 -5 2 -4 3 -3"),"-6 -5 -4 -3 0 1 2 3");}
#[test] fn lesson_42(){assert_eq!(solve("3 -3 4 -2 5 -1 6 0"),"-3 -2 -1 0 3 4 5 6");}
#[test] fn lesson_43(){assert_eq!(solve("6 0 -6 1 -5 2 -4 3"),"-6 -5 -4 0 1 2 3 6");}
#[test] fn lesson_44(){assert_eq!(solve("-4 3 -3 4 -2 5 -1 6"),"-4 -3 -2 -1 3 4 5 6");}
#[test] fn lesson_45(){assert_eq!(solve("-1 6 0 -6 1 -5 2 -4"),"-6 -5 -4 -1 0 1 2 6");}
#[test] fn lesson_46(){assert_eq!(solve("2 -4 3 -3 4 -2 5 -1"),"-4 -3 -2 -1 2 3 4 5");}
#[test] fn lesson_47(){assert_eq!(solve("5 -1 6 0 -6 1 -5 2"),"-6 -5 -1 0 1 2 5 6");}
#[test] fn lesson_48(){assert_eq!(solve("-5 2 -4 3 -3 4 -2 5"),"-5 -4 -3 -2 2 3 4 5");}
#[test] fn lesson_49(){assert_eq!(solve("-2 5 -1 6 0 -6 1 -5"),"-6 -5 -2 -1 0 1 5 6");}}
mod merge{fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn lesson_0(){assert_eq!(solve("-5 -4 -3 -2 1 2 3 4|-4 -2 0 3 5"),"-5 -4 -4 -3 -2 -2 0 1 2 3 3 4 5");}
#[test] fn lesson_1(){assert_eq!(solve("-6 -2 -1 0 1 4 5 6|-3 -1 1 3 5"),"-6 -3 -2 -1 -1 0 1 1 3 4 5 5 6");}
#[test] fn lesson_2(){assert_eq!(solve("-6 -5 -4 -3 1 2 3 4|-5 -3 -1 2 4"),"-6 -5 -5 -4 -3 -3 -1 1 2 2 3 4 4");}
#[test] fn lesson_3(){assert_eq!(solve("-6 -3 -2 -1 0 4 5 6|-4 -2 0 2 4"),"-6 -4 -3 -2 -2 -1 0 0 2 4 4 5 6");}
#[test] fn lesson_4(){assert_eq!(solve("-6 -5 -4 -3 0 1 2 3|-4 -2 1 3 5"),"-6 -5 -4 -4 -3 -2 0 1 1 2 3 3 5");}
#[test] fn lesson_5(){assert_eq!(solve("-3 -2 -1 0 3 4 5 6|-5 -3 -1 1 3"),"-5 -3 -3 -2 -1 -1 0 1 3 3 4 5 6");}
#[test] fn lesson_6(){assert_eq!(solve("-6 -5 -4 0 1 2 3 6|-5 -3 0 2 4"),"-6 -5 -5 -4 -3 0 0 1 2 2 3 4 6");}
#[test] fn lesson_7(){assert_eq!(solve("-4 -3 -2 -1 3 4 5 6|-4 -2 0 2 5"),"-4 -4 -3 -2 -2 -1 0 2 3 4 5 5 6");}
#[test] fn lesson_8(){assert_eq!(solve("-6 -5 -4 -1 0 1 2 6|-4 -1 1 3 5"),"-6 -5 -4 -4 -1 -1 0 1 1 2 3 5 6");}
#[test] fn lesson_9(){assert_eq!(solve("-4 -3 -2 -1 2 3 4 5|-5 -3 -1 1 4"),"-5 -4 -3 -3 -2 -1 -1 1 2 3 4 4 5");}
#[test] fn lesson_10(){assert_eq!(solve("-6 -5 -1 0 1 2 5 6|-5 -2 0 2 4"),"-6 -5 -5 -2 -1 0 0 1 2 2 4 5 6");}
#[test] fn lesson_11(){assert_eq!(solve("-5 -4 -3 -2 2 3 4 5|-4 -2 0 3 5"),"-5 -4 -4 -3 -2 -2 0 2 3 3 4 5 5");}
#[test] fn lesson_12(){assert_eq!(solve("-6 -5 -2 -1 0 1 5 6|-3 -1 1 3 5"),"-6 -5 -3 -2 -1 -1 0 1 1 3 5 5 6");}
#[test] fn lesson_13(){assert_eq!(solve("-5 -4 -3 -2 1 2 3 4|-5 -3 -1 2 4"),"-5 -5 -4 -3 -3 -2 -1 1 2 2 3 4 4");}
#[test] fn lesson_14(){assert_eq!(solve("-6 -2 -1 0 1 4 5 6|-4 -2 0 2 4"),"-6 -4 -2 -2 -1 0 0 1 2 4 4 5 6");}
#[test] fn lesson_15(){assert_eq!(solve("-6 -5 -4 -3 1 2 3 4|-4 -2 1 3 5"),"-6 -5 -4 -4 -3 -2 1 1 2 3 3 4 5");}
#[test] fn lesson_16(){assert_eq!(solve("-6 -3 -2 -1 0 4 5 6|-5 -3 -1 1 3"),"-6 -5 -3 -3 -2 -1 -1 0 1 3 4 5 6");}
#[test] fn lesson_17(){assert_eq!(solve("-6 -5 -4 -3 0 1 2 3|-5 -3 0 2 4"),"-6 -5 -5 -4 -3 -3 0 0 1 2 2 3 4");}
#[test] fn lesson_18(){assert_eq!(solve("-3 -2 -1 0 3 4 5 6|-4 -2 0 2 5"),"-4 -3 -2 -2 -1 0 0 2 3 4 5 5 6");}
#[test] fn lesson_19(){assert_eq!(solve("-6 -5 -4 0 1 2 3 6|-4 -1 1 3 5"),"-6 -5 -4 -4 -1 0 1 1 2 3 3 5 6");}
#[test] fn lesson_20(){assert_eq!(solve("-4 -3 -2 -1 3 4 5 6|-5 -3 -1 1 4"),"-5 -4 -3 -3 -2 -1 -1 1 3 4 4 5 6");}
#[test] fn lesson_21(){assert_eq!(solve("-6 -5 -4 -1 0 1 2 6|-5 -2 0 2 4"),"-6 -5 -5 -4 -2 -1 0 0 1 2 2 4 6");}
#[test] fn lesson_22(){assert_eq!(solve("-4 -3 -2 -1 2 3 4 5|-4 -2 0 3 5"),"-4 -4 -3 -2 -2 -1 0 2 3 3 4 5 5");}
#[test] fn lesson_23(){assert_eq!(solve("-6 -5 -1 0 1 2 5 6|-3 -1 1 3 5"),"-6 -5 -3 -1 -1 0 1 1 2 3 5 5 6");}
#[test] fn lesson_24(){assert_eq!(solve("-5 -4 -3 -2 2 3 4 5|-5 -3 -1 2 4"),"-5 -5 -4 -3 -3 -2 -1 2 2 3 4 4 5");}
#[test] fn lesson_25(){assert_eq!(solve("-6 -5 -2 -1 0 1 5 6|-4 -2 0 2 4"),"-6 -5 -4 -2 -2 -1 0 0 1 2 4 5 6");}
#[test] fn lesson_26(){assert_eq!(solve("-5 -4 -3 -2 1 2 3 4|-4 -2 1 3 5"),"-5 -4 -4 -3 -2 -2 1 1 2 3 3 4 5");}
#[test] fn lesson_27(){assert_eq!(solve("-6 -2 -1 0 1 4 5 6|-5 -3 -1 1 3"),"-6 -5 -3 -2 -1 -1 0 1 1 3 4 5 6");}
#[test] fn lesson_28(){assert_eq!(solve("-6 -5 -4 -3 1 2 3 4|-5 -3 0 2 4"),"-6 -5 -5 -4 -3 -3 0 1 2 2 3 4 4");}
#[test] fn lesson_29(){assert_eq!(solve("-6 -3 -2 -1 0 4 5 6|-4 -2 0 2 5"),"-6 -4 -3 -2 -2 -1 0 0 2 4 5 5 6");}
#[test] fn lesson_30(){assert_eq!(solve("-6 -5 -4 -3 0 1 2 3|-4 -1 1 3 5"),"-6 -5 -4 -4 -3 -1 0 1 1 2 3 3 5");}
#[test] fn lesson_31(){assert_eq!(solve("-3 -2 -1 0 3 4 5 6|-5 -3 -1 1 4"),"-5 -3 -3 -2 -1 -1 0 1 3 4 4 5 6");}
#[test] fn lesson_32(){assert_eq!(solve("-6 -5 -4 0 1 2 3 6|-5 -2 0 2 4"),"-6 -5 -5 -4 -2 0 0 1 2 2 3 4 6");}
#[test] fn lesson_33(){assert_eq!(solve("-4 -3 -2 -1 3 4 5 6|-4 -2 0 3 5"),"-4 -4 -3 -2 -2 -1 0 3 3 4 5 5 6");}
#[test] fn lesson_34(){assert_eq!(solve("-6 -5 -4 -1 0 1 2 6|-3 -1 1 3 5"),"-6 -5 -4 -3 -1 -1 0 1 1 2 3 5 6");}
#[test] fn lesson_35(){assert_eq!(solve("-4 -3 -2 -1 2 3 4 5|-5 -3 -1 2 4"),"-5 -4 -3 -3 -2 -1 -1 2 2 3 4 4 5");}
#[test] fn lesson_36(){assert_eq!(solve("-6 -5 -1 0 1 2 5 6|-4 -2 0 2 4"),"-6 -5 -4 -2 -1 0 0 1 2 2 4 5 6");}
#[test] fn lesson_37(){assert_eq!(solve("-5 -4 -3 -2 2 3 4 5|-4 -2 1 3 5"),"-5 -4 -4 -3 -2 -2 1 2 3 3 4 5 5");}
#[test] fn lesson_38(){assert_eq!(solve("-6 -5 -2 -1 0 1 5 6|-5 -3 -1 1 3"),"-6 -5 -5 -3 -2 -1 -1 0 1 1 3 5 6");}
#[test] fn lesson_39(){assert_eq!(solve("-5 -4 -3 -2 1 2 3 4|-5 -3 0 2 4"),"-5 -5 -4 -3 -3 -2 0 1 2 2 3 4 4");}
#[test] fn lesson_40(){assert_eq!(solve("-6 -2 -1 0 1 4 5 6|-4 -2 0 2 5"),"-6 -4 -2 -2 -1 0 0 1 2 4 5 5 6");}
#[test] fn lesson_41(){assert_eq!(solve("-6 -5 -4 -3 1 2 3 4|-4 -1 1 3 5"),"-6 -5 -4 -4 -3 -1 1 1 2 3 3 4 5");}
#[test] fn lesson_42(){assert_eq!(solve("-6 -3 -2 -1 0 4 5 6|-5 -3 -1 1 4"),"-6 -5 -3 -3 -2 -1 -1 0 1 4 4 5 6");}
#[test] fn lesson_43(){assert_eq!(solve("-6 -5 -4 -3 0 1 2 3|-5 -2 0 2 4"),"-6 -5 -5 -4 -3 -2 0 0 1 2 2 3 4");}
#[test] fn lesson_44(){assert_eq!(solve("-3 -2 -1 0 3 4 5 6|-4 -2 0 3 5"),"-4 -3 -2 -2 -1 0 0 3 3 4 5 5 6");}
#[test] fn lesson_45(){assert_eq!(solve("-6 -5 -4 0 1 2 3 6|-3 -1 1 3 5"),"-6 -5 -4 -3 -1 0 1 1 2 3 3 5 6");}
#[test] fn lesson_46(){assert_eq!(solve("-4 -3 -2 -1 3 4 5 6|-5 -3 -1 2 4"),"-5 -4 -3 -3 -2 -1 -1 2 3 4 4 5 6");}
#[test] fn lesson_47(){assert_eq!(solve("-6 -5 -4 -1 0 1 2 6|-4 -2 0 2 4"),"-6 -5 -4 -4 -2 -1 0 0 1 2 2 4 6");}
#[test] fn lesson_48(){assert_eq!(solve("-4 -3 -2 -1 2 3 4 5|-4 -2 1 3 5"),"-4 -4 -3 -2 -2 -1 1 2 3 3 4 5 5");}
#[test] fn lesson_49(){assert_eq!(solve("-6 -5 -1 0 1 2 5 6|-5 -3 -1 1 3"),"-6 -5 -5 -3 -1 -1 0 1 1 2 3 5 6");}}