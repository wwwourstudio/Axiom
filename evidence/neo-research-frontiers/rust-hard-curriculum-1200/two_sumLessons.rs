fn solve(s:&str)->String{let Some((t,x))=s.split_once('|')else{return "invalid".into()};let Ok(t)=t.parse::<i64>()else{return "invalid".into()};let Ok(v)=x.split_whitespace().map(str::parse::<i64>).collect::<Result<Vec<_>,_>>()else{return "invalid".into()};for i in 0..v.len(){for j in i+1..v.len(){if v[i].checked_add(v[j])==Some(t){return format!("{i} {j}")}}}"none".into()}
#[test] fn lesson_0(){assert_eq!(solve("80|-30 -19 -8"),"none");}
#[test] fn lesson_1(){assert_eq!(solve("7|-13 -2 9 20"),"0 3");}
#[test] fn lesson_2(){assert_eq!(solve("82|4 15 26 -24 -13"),"none");}
#[test] fn lesson_3(){assert_eq!(solve("36|21 -29 -18 -7 4 15"),"0 5");}
#[test] fn lesson_4(){assert_eq!(solve("84|-23 -12 -1 10 21 -29 -18"),"none");}
#[test] fn lesson_5(){assert_eq!(solve("4|-6 5 16 27 -23 -12 -1 10"),"0 7");}
#[test] fn lesson_6(){assert_eq!(solve("86|11 22 -28 -17 -6 5 16 27 -23"),"none");}
#[test] fn lesson_7(){assert_eq!(solve("33|28 -22 -11 0 11 22 -28 -17 -6 5"),"0 9");}
#[test] fn lesson_8(){assert_eq!(solve("88|-16 -5 6"),"none");}
#[test] fn lesson_9(){assert_eq!(solve("-26|1 12 23 -27"),"0 3");}
#[test] fn lesson_10(){assert_eq!(solve("90|18 29 -21 -10 1"),"none");}
#[test] fn lesson_11(){assert_eq!(solve("3|-26 -15 -4 7 18 29"),"0 5");}
#[test] fn lesson_12(){assert_eq!(solve("92|-9 2 13 24 -26 -15 -4"),"none");}
#[test] fn lesson_13(){assert_eq!(solve("32|8 19 30 -20 -9 2 13 24"),"0 7");}
#[test] fn lesson_14(){assert_eq!(solve("94|25 -25 -14 -3 8 19 30 -20 -9"),"none");}
#[test] fn lesson_15(){assert_eq!(solve("0|-19 -8 3 14 25 -25 -14 -3 8 19"),"0 9");}
#[test] fn lesson_16(){assert_eq!(solve("96|-2 9 20"),"none");}
#[test] fn lesson_17(){assert_eq!(solve("2|15 26 -24 -13"),"0 3");}
#[test] fn lesson_18(){assert_eq!(solve("98|-29 -18 -7 4 15"),"none");}
#[test] fn lesson_19(){assert_eq!(solve("-30|-12 -1 10 21 -29 -18"),"0 5");}
#[test] fn lesson_20(){assert_eq!(solve("100|5 16 27 -23 -12 -1 10"),"none");}
#[test] fn lesson_21(){assert_eq!(solve("-1|22 -28 -17 -6 5 16 27 -23"),"0 7");}
#[test] fn lesson_22(){assert_eq!(solve("102|-22 -11 0 11 22 -28 -17 -6 5"),"none");}
#[test] fn lesson_23(){assert_eq!(solve("-33|-5 6 17 28 -22 -11 0 11 22 -28"),"0 9");}
#[test] fn lesson_24(){assert_eq!(solve("104|12 23 -27"),"none");}
#[test] fn lesson_25(){assert_eq!(solve("30|29 -21 -10 1"),"0 3");}
#[test] fn lesson_26(){assert_eq!(solve("106|-15 -4 7 18 29"),"none");}
#[test] fn lesson_27(){assert_eq!(solve("-2|2 13 24 -26 -15 -4"),"0 5");}
#[test] fn lesson_28(){assert_eq!(solve("108|19 30 -20 -9 2 13 24"),"none");}
#[test] fn lesson_29(){assert_eq!(solve("-34|-25 -14 -3 8 19 30 -20 -9"),"0 7");}
#[test] fn lesson_30(){assert_eq!(solve("110|-8 3 14 25 -25 -14 -3 8 19"),"none");}
#[test] fn lesson_31(){assert_eq!(solve("-5|9 20 -30 -19 -8 3 14 25 -25 -14"),"0 9");}
#[test] fn lesson_32(){assert_eq!(solve("112|26 -24 -13"),"none");}
#[test] fn lesson_33(){assert_eq!(solve("-3|-18 -7 4 15"),"0 3");}
#[test] fn lesson_34(){assert_eq!(solve("114|-1 10 21 -29 -18"),"none");}
#[test] fn lesson_35(){assert_eq!(solve("26|16 27 -23 -12 -1 10"),"0 5");}
#[test] fn lesson_36(){assert_eq!(solve("116|-28 -17 -6 5 16 27 -23"),"none");}
#[test] fn lesson_37(){assert_eq!(solve("-6|-11 0 11 22 -28 -17 -6 5"),"0 7");}
#[test] fn lesson_38(){assert_eq!(solve("118|6 17 28 -22 -11 0 11 22 -28"),"none");}
#[test] fn lesson_39(){assert_eq!(solve("23|23 -27 -16 -5 6 17 28 -22 -11 0"),"0 9");}
#[test] fn lesson_40(){assert_eq!(solve("120|-21 -10 1"),"none");}
#[test] fn lesson_41(){assert_eq!(solve("25|-4 7 18 29"),"0 3");}
#[test] fn lesson_42(){assert_eq!(solve("122|13 24 -26 -15 -4"),"none");}
#[test] fn lesson_43(){assert_eq!(solve("54|30 -20 -9 2 13 24"),"0 5");}
#[test] fn lesson_44(){assert_eq!(solve("124|-14 -3 8 19 30 -20 -9"),"none");}
#[test] fn lesson_45(){assert_eq!(solve("22|3 14 25 -25 -14 -3 8 19"),"0 7");}
#[test] fn lesson_46(){assert_eq!(solve("126|20 -30 -19 -8 3 14 25 -25 -14"),"none");}
#[test] fn lesson_47(){assert_eq!(solve("-10|-24 -13 -2 9 20 -30 -19 -8 3 14"),"0 9");}
#[test] fn lesson_48(){assert_eq!(solve("128|-7 4 15"),"none");}
#[test] fn lesson_49(){assert_eq!(solve("-8|10 21 -29 -18"),"0 3");}
#[test] fn lesson_50(){assert_eq!(solve("130|27 -23 -12 -1 10"),"none");}
#[test] fn lesson_51(){assert_eq!(solve("-40|-17 -6 5 16 27 -23"),"0 5");}
#[test] fn lesson_52(){assert_eq!(solve("132|0 11 22 -28 -17 -6 5"),"none");}
#[test] fn lesson_53(){assert_eq!(solve("-11|17 28 -22 -11 0 11 22 -28"),"0 7");}
#[test] fn lesson_54(){assert_eq!(solve("134|-27 -16 -5 6 17 28 -22 -11 0"),"none");}
#[test] fn lesson_55(){assert_eq!(solve("18|-10 1 12 23 -27 -16 -5 6 17 28"),"0 9");}
#[test] fn lesson_56(){assert_eq!(solve("136|7 18 29"),"none");}
#[test] fn lesson_57(){assert_eq!(solve("20|24 -26 -15 -4"),"0 3");}
#[test] fn lesson_58(){assert_eq!(solve("138|-20 -9 2 13 24"),"none");}
#[test] fn lesson_59(){assert_eq!(solve("-12|-3 8 19 30 -20 -9"),"0 5");}
#[test] fn lesson_60(){assert_eq!(solve("140|14 25 -25 -14 -3 8 19"),"none");}
#[test] fn lesson_61(){assert_eq!(solve("-44|-30 -19 -8 3 14 25 -25 -14"),"0 7");}
#[test] fn lesson_62(){assert_eq!(solve("142|-13 -2 9 20 -30 -19 -8 3 14"),"none");}
#[test] fn lesson_63(){assert_eq!(solve("-15|4 15 26 -24 -13 -2 9 20 -30 -19"),"0 9");}
#[test] fn lesson_64(){assert_eq!(solve("144|21 -29 -18"),"none");}
#[test] fn lesson_65(){assert_eq!(solve("-13|-23 -12 -1 10"),"0 3");}
#[test] fn lesson_66(){assert_eq!(solve("146|-6 5 16 27 -23"),"none");}
#[test] fn lesson_67(){assert_eq!(solve("16|11 22 -28 -17 -6 5"),"0 5");}
#[test] fn lesson_68(){assert_eq!(solve("148|28 -22 -11 0 11 22 -28"),"none");}
#[test] fn lesson_69(){assert_eq!(solve("-16|-16 -5 6 17 28 -22 -11 0"),"0 7");}
#[test] fn lesson_70(){assert_eq!(solve("150|1 12 23 -27 -16 -5 6 17 28"),"none");}
#[test] fn lesson_71(){assert_eq!(solve("13|18 29 -21 -10 1 12 23 -27 -16 -5"),"0 9");}
#[test] fn lesson_72(){assert_eq!(solve("152|-26 -15 -4"),"none");}
#[test] fn lesson_73(){assert_eq!(solve("15|-9 2 13 24"),"0 3");}
#[test] fn lesson_74(){assert_eq!(solve("154|8 19 30 -20 -9"),"none");}
#[test] fn lesson_75(){assert_eq!(solve("44|25 -25 -14 -3 8 19"),"0 5");}
#[test] fn lesson_76(){assert_eq!(solve("156|-19 -8 3 14 25 -25 -14"),"none");}
#[test] fn lesson_77(){assert_eq!(solve("12|-2 9 20 -30 -19 -8 3 14"),"0 7");}
#[test] fn lesson_78(){assert_eq!(solve("158|15 26 -24 -13 -2 9 20 -30 -19"),"none");}
#[test] fn lesson_79(){assert_eq!(solve("-20|-29 -18 -7 4 15 26 -24 -13 -2 9"),"0 9");}
#[test] fn lesson_80(){assert_eq!(solve("160|-12 -1 10"),"none");}
#[test] fn lesson_81(){assert_eq!(solve("-18|5 16 27 -23"),"0 3");}
#[test] fn lesson_82(){assert_eq!(solve("162|22 -28 -17 -6 5"),"none");}
#[test] fn lesson_83(){assert_eq!(solve("-50|-22 -11 0 11 22 -28"),"0 5");}
#[test] fn lesson_84(){assert_eq!(solve("164|-5 6 17 28 -22 -11 0"),"none");}
#[test] fn lesson_85(){assert_eq!(solve("40|12 23 -27 -16 -5 6 17 28"),"0 7");}
#[test] fn lesson_86(){assert_eq!(solve("166|29 -21 -10 1 12 23 -27 -16 -5"),"none");}
#[test] fn lesson_87(){assert_eq!(solve("8|-15 -4 7 18 29 -21 -10 1 12 23"),"0 9");}
#[test] fn lesson_88(){assert_eq!(solve("168|2 13 24"),"none");}
#[test] fn lesson_89(){assert_eq!(solve("10|19 30 -20 -9"),"0 3");}
#[test] fn lesson_90(){assert_eq!(solve("170|-25 -14 -3 8 19"),"none");}
#[test] fn lesson_91(){assert_eq!(solve("-22|-8 3 14 25 -25 -14"),"0 5");}
#[test] fn lesson_92(){assert_eq!(solve("172|9 20 -30 -19 -8 3 14"),"none");}
#[test] fn lesson_93(){assert_eq!(solve("7|26 -24 -13 -2 9 20 -30 -19"),"0 7");}
#[test] fn lesson_94(){assert_eq!(solve("174|-18 -7 4 15 26 -24 -13 -2 9"),"none");}
#[test] fn lesson_95(){assert_eq!(solve("-25|-1 10 21 -29 -18 -7 4 15 26 -24"),"0 9");}
#[test] fn lesson_96(){assert_eq!(solve("176|16 27 -23"),"none");}
#[test] fn lesson_97(){assert_eq!(solve("-23|-28 -17 -6 5"),"0 3");}
#[test] fn lesson_98(){assert_eq!(solve("178|-11 0 11 22 -28"),"none");}
#[test] fn lesson_99(){assert_eq!(solve("6|6 17 28 -22 -11 0"),"0 5");}