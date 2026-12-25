fn solve(input:&str)->String {let (left,right)=input.split_once('|').unwrap_or((input,""));let parse=|s:&str|s.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>(); let (Ok(a),Ok(b))=(parse(left),parse(right))else{return "invalid".into()};if !a.windows(2).all(|w|w[0]<=w[1])||!b.windows(2).all(|w|w[0]<=w[1]){return "invalid".into()}let(mut i,mut j)=(0,0);let mut out=Vec::new();while i<a.len()&&j<b.len(){if a[i]<=b[j]{out.push(a[i]);i+=1}else{out.push(b[j]);j+=1}}out.extend_from_slice(&a[i..]);out.extend_from_slice(&b[j..]);out.iter().map(i64::to_string).collect::<Vec<_>>().join(" ")}
#[test] fn lesson_0(){ assert_eq!(solve("-15|-14"),"-15 -14"); }
#[test] fn lesson_1(){ assert_eq!(solve("-4 3|-11"),"-11 -4 3"); }
#[test] fn lesson_2(){ assert_eq!(solve("-10 7 14|-8"),"-10 -8 7 14"); }
#[test] fn lesson_3(){ assert_eq!(solve("-13 -6 1 8|-5"),"-13 -6 -5 1 8"); }
#[test] fn lesson_4(){ assert_eq!(solve("-12 -5 -2 5 12|-2"),"-12 -5 -2 -2 5 12"); }
#[test] fn lesson_5(){ assert_eq!(solve("-15 -8 -1 6 9 13|1"),"-15 -8 -1 1 6 9 13"); }
#[test] fn lesson_6(){ assert_eq!(solve("-14 -11 -7 -4 0 3 10|4"),"-14 -11 -7 -4 0 3 4 10"); }
#[test] fn lesson_7(){ assert_eq!(solve("-13 -10 -3 0 4 7 11 14|7"),"-13 -10 -3 0 4 7 7 11 14"); }
#[test] fn lesson_8(){ assert_eq!(solve("11|-14 10"),"-14 10 11"); }
#[test] fn lesson_9(){ assert_eq!(solve("-9 -2|-11 13"),"-11 -9 -2 13"); }
#[test] fn lesson_10(){ assert_eq!(solve("-15 2 9|-13 -8"),"-15 -13 -8 2 9"); }
#[test] fn lesson_11(){ assert_eq!(solve("-11 -4 3 13|-10 -5"),"-11 -10 -5 -4 3 13"); }
#[test] fn lesson_12(){ assert_eq!(solve("-10 -7 0 7 14|-7 -2"),"-10 -7 -7 -2 0 7 14"); }
#[test] fn lesson_13(){ assert_eq!(solve("-13 -6 1 4 8 11|-4 1"),"-13 -6 -4 1 1 4 8 11"); }
#[test] fn lesson_14(){ assert_eq!(solve("-12 -9 -5 -2 5 12 15|-1 4"),"-12 -9 -5 -2 -1 4 5 12 15"); }
#[test] fn lesson_15(){ assert_eq!(solve("-15 -8 -5 -1 2 6 9 13|2 7"),"-15 -8 -5 -1 2 2 6 7 9 13"); }
#[test] fn lesson_16(){ assert_eq!(solve("6|-14 5 10"),"-14 5 6 10"); }
#[test] fn lesson_17(){ assert_eq!(solve("-14 -7|-11 8 13"),"-14 -11 -7 8 13"); }
#[test] fn lesson_18(){ assert_eq!(solve("-3 4 11|-13 -8 11"),"-13 -8 -3 4 11 11"); }
#[test] fn lesson_19(){ assert_eq!(solve("-9 -2 8 15|-10 -5 14"),"-10 -9 -5 -2 8 14 15"); }
#[test] fn lesson_20(){ assert_eq!(solve("-15 -12 -5 2 9|-12 -7 -2"),"-15 -12 -12 -7 -5 -2 2 9"); }
#[test] fn lesson_21(){ assert_eq!(solve("-11 -4 -1 3 6 13|-9 -4 1"),"-11 -9 -4 -4 -1 1 3 6 13"); }
#[test] fn lesson_22(){ assert_eq!(solve("-14 -10 -7 0 7 10 14|-6 -1 4"),"-14 -10 -7 -6 -1 0 4 7 10 14"); }
#[test] fn lesson_23(){ assert_eq!(solve("-13 -10 -6 -3 1 4 8 11|-3 2 7"),"-13 -10 -6 -3 -3 1 2 4 7 8 11"); }
#[test] fn lesson_24(){ assert_eq!(solve("1|-14 0 5 10"),"-14 0 1 5 10"); }
#[test] fn lesson_25(){ assert_eq!(solve("-12 12|-11 3 8 13"),"-12 -11 3 8 12 13"); }
#[test] fn lesson_26(){ assert_eq!(solve("-8 -1 6|-13 -8 6 11"),"-13 -8 -8 -1 6 6 11"); }
#[test] fn lesson_27(){ assert_eq!(solve("-14 -7 3 10|-10 -5 9 14"),"-14 -10 -7 -5 3 9 10 14"); }
#[test] fn lesson_28(){ assert_eq!(solve("-10 -3 4 11 14|-12 -7 -2 12"),"-12 -10 -7 -3 -2 4 11 12 14"); }
#[test] fn lesson_29(){ assert_eq!(solve("-9 -6 -2 1 8 15|-14 -9 -4 1"),"-14 -9 -9 -6 -4 -2 1 1 8 15"); }
#[test] fn lesson_30(){ assert_eq!(solve("-15 -12 -5 2 5 9 12|-11 -6 -1 4"),"-15 -12 -11 -6 -5 -1 2 4 5 9 12"); }
#[test] fn lesson_31(){ assert_eq!(solve("-15 -11 -8 -4 -1 3 6 13|-8 -3 2 7"),"-15 -11 -8 -8 -4 -3 -1 2 3 6 7 13"); }
#[test] fn lesson_32(){ assert_eq!(solve("-4|-14 -5 0 5 10"),"-14 -5 -4 0 5 10"); }
#[test] fn lesson_33(){ assert_eq!(solve("7 14|-11 -2 3 8 13"),"-11 -2 3 7 8 13 14"); }
#[test] fn lesson_34(){ assert_eq!(solve("-13 -6 1|-13 -8 1 6 11"),"-13 -13 -8 -6 1 1 6 11"); }
#[test] fn lesson_35(){ assert_eq!(solve("-12 -2 5 12|-10 -5 4 9 14"),"-12 -10 -5 -2 4 5 9 12 14"); }
#[test] fn lesson_36(){ assert_eq!(solve("-15 -8 -1 6 9|-12 -7 -2 7 12"),"-15 -12 -8 -7 -2 -1 6 7 9 12"); }
#[test] fn lesson_37(){ assert_eq!(solve("-14 -11 -7 -4 3 10|-14 -9 -4 1 10"),"-14 -14 -11 -9 -7 -4 -4 1 3 10 10"); }
#[test] fn lesson_38(){ assert_eq!(solve("-10 -3 0 4 7 11 14|-11 -6 -1 4 13"),"-11 -10 -6 -3 -1 0 4 4 7 11 13 14"); }
#[test] fn lesson_39(){ assert_eq!(solve("-13 -9 -6 -2 1 8 11 15|-13 -8 -3 2 7"),"-13 -13 -9 -8 -6 -3 -2 1 2 7 8 11 15"); }
#[test] fn lesson_40(){ assert_eq!(solve("-9|-14 -10 -5 0 5 10"),"-14 -10 -9 -5 0 5 10"); }
#[test] fn lesson_41(){ assert_eq!(solve("2 9|-11 -7 -2 3 8 13"),"-11 -7 -2 2 3 8 9 13"); }
#[test] fn lesson_42(){ assert_eq!(solve("-11 -4 13|-13 -8 -4 1 6 11"),"-13 -11 -8 -4 -4 1 6 11 13"); }
#[test] fn lesson_43(){ assert_eq!(solve("-7 0 7 14|-10 -5 -1 4 9 14"),"-10 -7 -5 -1 0 4 7 9 14 14"); }
#[test] fn lesson_44(){ assert_eq!(solve("-13 -6 1 4 11|-12 -7 -2 2 7 12"),"-13 -12 -7 -6 -2 1 2 4 7 11 12"); }
#[test] fn lesson_45(){ assert_eq!(solve("-12 -9 -2 5 12 15|-14 -9 -4 1 5 10"),"-14 -12 -9 -9 -4 -2 1 5 5 10 12 15"); }
#[test] fn lesson_46(){ assert_eq!(solve("-15 -8 -5 -1 2 6 9|-11 -6 -1 4 8 13"),"-15 -11 -8 -6 -5 -1 -1 2 4 6 8 9 13"); }
#[test] fn lesson_47(){ assert_eq!(solve("-14 -11 -7 -4 3 6 10 13|-13 -8 -3 2 7 11"),"-14 -13 -11 -8 -7 -4 -3 2 3 6 7 10 11 13"); }
#[test] fn lesson_48(){ assert_eq!(solve("-14|-14 -10 -5 0 5 10 14"),"-14 -14 -10 -5 0 5 10 14"); }
#[test] fn lesson_49(){ assert_eq!(solve("-3 4|-12 -11 -7 -2 3 8 13"),"-12 -11 -7 -3 -2 3 4 8 13"); }
#[test] fn lesson_50(){ assert_eq!(solve("-9 8 15|-13 -9 -8 -4 1 6 11"),"-13 -9 -9 -8 -4 1 6 8 11 15"); }
#[test] fn lesson_51(){ assert_eq!(solve("-12 -5 2 9|-10 -6 -5 -1 4 9 14"),"-12 -10 -6 -5 -5 -1 2 4 9 9 14"); }
#[test] fn lesson_52(){ assert_eq!(solve("-11 -4 -1 6 13|-12 -7 -3 -2 2 7 12"),"-12 -11 -7 -4 -3 -2 -1 2 6 7 12 13"); }
#[test] fn lesson_53(){ assert_eq!(solve("-14 -7 0 7 10 14|-14 -9 -4 0 1 5 10"),"-14 -14 -9 -7 -4 0 0 1 5 7 10 10 14"); }
#[test] fn lesson_54(){ assert_eq!(solve("-13 -10 -6 -3 1 4 11|-11 -6 -1 3 4 8 13"),"-13 -11 -10 -6 -6 -3 -1 1 3 4 4 8 11 13"); }
#[test] fn lesson_55(){ assert_eq!(solve("-12 -9 -2 1 5 8 12 15|-13 -8 -3 2 6 7 11"),"-13 -12 -9 -8 -3 -2 1 2 5 6 7 8 11 12 15"); }
#[test] fn lesson_56(){ assert_eq!(solve("12|9"),"9 12"); }
#[test] fn lesson_57(){ assert_eq!(solve("-8 -1|12"),"-8 -1 12"); }
#[test] fn lesson_58(){ assert_eq!(solve("-14 3 10|-14"),"-14 -14 3 10"); }
#[test] fn lesson_59(){ assert_eq!(solve("-10 -3 4 14|-11"),"-11 -10 -3 4 14"); }
#[test] fn lesson_60(){ assert_eq!(solve("-9 -6 1 8 15|-8"),"-9 -8 -6 1 8 15"); }
#[test] fn lesson_61(){ assert_eq!(solve("-12 -5 2 5 9 12|-5"),"-12 -5 -5 2 5 9 12"); }
#[test] fn lesson_62(){ assert_eq!(solve("-15 -11 -8 -4 -1 6 13|-2"),"-15 -11 -8 -4 -2 -1 6 13"); }
#[test] fn lesson_63(){ assert_eq!(solve("-14 -7 -4 0 3 7 10 14|1"),"-14 -7 -4 0 1 3 7 10 14"); }
#[test] fn lesson_64(){ assert_eq!(solve("7|4 9"),"4 7 9"); }
#[test] fn lesson_65(){ assert_eq!(solve("-13 -6|7 12"),"-13 -6 7 12"); }
#[test] fn lesson_66(){ assert_eq!(solve("-2 5 12|-14 10"),"-14 -2 5 10 12"); }
#[test] fn lesson_67(){ assert_eq!(solve("-15 -8 -1 9|-11 13"),"-15 -11 -8 -1 9 13"); }
#[test] fn lesson_68(){ assert_eq!(solve("-14 -11 -4 3 10|-13 -8"),"-14 -13 -11 -8 -4 3 10"); }
#[test] fn lesson_69(){ assert_eq!(solve("-10 -3 0 4 7 14|-10 -5"),"-10 -10 -5 -3 0 4 7 14"); }
#[test] fn lesson_70(){ assert_eq!(solve("-13 -9 -6 1 8 11 15|-7 -2"),"-13 -9 -7 -6 -2 1 8 11 15"); }
#[test] fn lesson_71(){ assert_eq!(solve("-12 -9 -5 -2 2 5 9 12|-4 1"),"-12 -9 -5 -4 -2 1 2 5 9 12"); }
#[test] fn lesson_72(){ assert_eq!(solve("2|-1 4 9"),"-1 2 4 9"); }
#[test] fn lesson_73(){ assert_eq!(solve("-11 13|2 7 12"),"-11 2 7 12 13"); }
#[test] fn lesson_74(){ assert_eq!(solve("-7 0 7|-14 5 10"),"-14 -7 0 5 7 10"); }
#[test] fn lesson_75(){ assert_eq!(solve("-13 -6 4 11|-11 8 13"),"-13 -11 -6 4 8 11 13"); }
#[test] fn lesson_76(){ assert_eq!(solve("-9 -2 5 12 15|-13 -8 11"),"-13 -9 -8 -2 5 11 12 15"); }
#[test] fn lesson_77(){ assert_eq!(solve("-15 -8 -5 -1 2 9|-10 -5 14"),"-15 -10 -8 -5 -5 -1 2 9 14"); }
#[test] fn lesson_78(){ assert_eq!(solve("-14 -11 -4 3 6 10 13|-12 -7 -2"),"-14 -12 -11 -7 -4 -2 3 6 10 13"); }
#[test] fn lesson_79(){ assert_eq!(solve("-14 -10 -7 -3 0 4 7 14|-9 -4 1"),"-14 -10 -9 -7 -4 -3 0 1 4 7 14"); }
#[test] fn lesson_80(){ assert_eq!(solve("-3|-6 -1 4 9"),"-6 -3 -1 4 9"); }
#[test] fn lesson_81(){ assert_eq!(solve("8 15|-3 2 7 12"),"-3 2 7 8 12 15"); }
#[test] fn lesson_82(){ assert_eq!(solve("-12 -5 2|-14 0 5 10"),"-14 -12 -5 0 2 5 10"); }
#[test] fn lesson_83(){ assert_eq!(solve("-11 -1 6 13|-11 3 8 13"),"-11 -11 -1 3 6 8 13 13"); }
#[test] fn lesson_84(){ assert_eq!(solve("-14 -7 0 7 10|-13 -8 6 11"),"-14 -13 -8 -7 0 6 7 10 11"); }
#[test] fn lesson_85(){ assert_eq!(solve("-13 -10 -6 -3 4 11|-10 -5 9 14"),"-13 -10 -10 -6 -5 -3 4 9 11 14"); }
#[test] fn lesson_86(){ assert_eq!(solve("-9 -2 1 5 8 12 15|-12 -7 -2 12"),"-12 -9 -7 -2 -2 1 5 8 12 12 15"); }
#[test] fn lesson_87(){ assert_eq!(solve("-15 -12 -8 -5 -1 2 9 12|-14 -9 -4 1"),"-15 -14 -12 -9 -8 -5 -4 -1 1 2 9 12"); }
#[test] fn lesson_88(){ assert_eq!(solve("-8|-11 -6 -1 4 9"),"-11 -8 -6 -1 4 9"); }
#[test] fn lesson_89(){ assert_eq!(solve("3 10|-8 -3 2 7 12"),"-8 -3 2 3 7 10 12"); }
#[test] fn lesson_90(){ assert_eq!(solve("-10 -3 14|-14 -5 0 5 10"),"-14 -10 -5 -3 0 5 10 14"); }
#[test] fn lesson_91(){ assert_eq!(solve("-6 1 8 15|-11 -2 3 8 13"),"-11 -6 -2 1 3 8 8 13 15"); }
#[test] fn lesson_92(){ assert_eq!(solve("-12 -5 2 5 12|-13 -8 1 6 11"),"-13 -12 -8 -5 1 2 5 6 11 12"); }
#[test] fn lesson_93(){ assert_eq!(solve("-15 -11 -8 -1 6 13|-10 -5 4 9 14"),"-15 -11 -10 -8 -5 -1 4 6 9 13 14"); }
#[test] fn lesson_94(){ assert_eq!(solve("-14 -7 -4 0 3 7 10|-12 -7 -2 7 12"),"-14 -12 -7 -7 -4 -2 0 3 7 7 10 12"); }
#[test] fn lesson_95(){ assert_eq!(solve("-13 -10 -6 -3 4 7 11 14|-14 -9 -4 1 10"),"-14 -13 -10 -9 -6 -4 -3 1 4 7 10 11 14"); }
#[test] fn lesson_96(){ assert_eq!(solve("-13|-11 -6 -1 4 9 13"),"-13 -11 -6 -1 4 9 13"); }
#[test] fn lesson_97(){ assert_eq!(solve("-2 5|-13 -8 -3 2 7 12"),"-13 -8 -3 -2 2 5 7 12"); }
#[test] fn lesson_98(){ assert_eq!(solve("-15 -8 9|-14 -10 -5 0 5 10"),"-15 -14 -10 -8 -5 0 5 9 10"); }
#[test] fn lesson_99(){ assert_eq!(solve("-11 -4 3 10|-11 -7 -2 3 8 13"),"-11 -11 -7 -4 -2 3 3 8 10 13"); }