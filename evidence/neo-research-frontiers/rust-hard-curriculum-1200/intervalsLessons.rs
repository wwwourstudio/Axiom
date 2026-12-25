fn solve(s:&str)->String{let mut v=Vec::<(i64,i64)>::new();for x in s.split_whitespace(){let Some((a,b))=x.split_once('-')else{return "invalid".into()};let (Ok(a),Ok(b))=(a.parse::<i64>(),b.parse::<i64>())else{return "invalid".into()};if a>b{return "invalid".into()}v.push((a,b));}v.sort_unstable();let mut out=Vec::<(i64,i64)>::new();for(a,b)in v{if let Some((_,end))=out.last_mut(){if a<=*end{*end=(*end).max(b);continue}}out.push((a,b));}out.iter().map(|(a,b)|format!("{a}-{b}")).collect::<Vec<_>>().join(" ")}
#[test] fn lesson_0(){assert_eq!(solve("0-1 13-17 26-33"),"0-1 13-17 26-33");}
#[test] fn lesson_1(){assert_eq!(solve("7-9 20-25 33-41 6-17"),"6-17 20-25 33-41");}
#[test] fn lesson_2(){assert_eq!(solve("14-17 27-33 0-9 13-25 26-29"),"0-9 13-25 26-33");}
#[test] fn lesson_3(){assert_eq!(solve("21-25 34-41 7-17 20-21 33-37 6-13"),"6-17 20-25 33-41");}
#[test] fn lesson_4(){assert_eq!(solve("28-33 1-9 14-25 27-29 0-5 13-21 26-37"),"0-9 13-25 26-37");}
#[test] fn lesson_5(){assert_eq!(solve("35-41 8-17 21-33 34-37 7-13 20-29 33-45 6-9"),"6-17 20-45");}
#[test] fn lesson_6(){assert_eq!(solve("2-9 15-25 28-29"),"2-9 15-25 28-29");}
#[test] fn lesson_7(){assert_eq!(solve("9-17 22-33 35-37 8-13"),"8-17 22-33 35-37");}
#[test] fn lesson_8(){assert_eq!(solve("16-25 29-41 2-5 15-21 28-37"),"2-5 15-25 28-41");}
#[test] fn lesson_9(){assert_eq!(solve("23-33 36-37 9-13 22-29 35-45 8-9"),"8-13 22-33 35-45");}
#[test] fn lesson_10(){assert_eq!(solve("30-41 3-5 16-21 29-37 2-13 15-17 28-33"),"2-13 15-21 28-41");}
#[test] fn lesson_11(){assert_eq!(solve("37-49 10-13 23-29 36-45 9-21 22-25 35-41 8-17"),"8-21 22-29 35-49");}
#[test] fn lesson_12(){assert_eq!(solve("4-5 17-21 30-37"),"4-5 17-21 30-37");}
#[test] fn lesson_13(){assert_eq!(solve("11-13 24-29 37-45 10-21"),"10-21 24-29 37-45");}
#[test] fn lesson_14(){assert_eq!(solve("18-21 31-37 4-13 17-29 30-33"),"4-13 17-29 30-37");}
#[test] fn lesson_15(){assert_eq!(solve("25-29 38-45 11-21 24-25 37-41 10-17"),"10-21 24-29 37-45");}
#[test] fn lesson_16(){assert_eq!(solve("32-37 5-13 18-29 31-33 4-9 17-25 30-41"),"4-13 17-29 30-41");}
#[test] fn lesson_17(){assert_eq!(solve("39-45 12-21 25-37 38-41 11-17 24-33 37-49 10-13"),"10-21 24-49");}
#[test] fn lesson_18(){assert_eq!(solve("6-13 19-29 32-33"),"6-13 19-29 32-33");}
#[test] fn lesson_19(){assert_eq!(solve("13-21 26-37 39-41 12-17"),"12-21 26-37 39-41");}
#[test] fn lesson_20(){assert_eq!(solve("20-29 33-45 6-9 19-25 32-41"),"6-9 19-29 32-45");}
#[test] fn lesson_21(){assert_eq!(solve("27-37 0-1 13-17 26-33 39-49 12-13"),"0-1 12-17 26-37 39-49");}
#[test] fn lesson_22(){assert_eq!(solve("34-45 7-9 20-25 33-41 6-17 19-21 32-37"),"6-17 19-25 32-45");}
#[test] fn lesson_23(){assert_eq!(solve("1-13 14-17 27-33 0-9 13-25 26-29 39-45 12-21"),"0-25 26-33 39-45");}
#[test] fn lesson_24(){assert_eq!(solve("8-9 21-25 34-41"),"8-9 21-25 34-41");}
#[test] fn lesson_25(){assert_eq!(solve("15-17 28-33 1-9 14-25"),"1-9 14-25 28-33");}
#[test] fn lesson_26(){assert_eq!(solve("22-25 35-41 8-17 21-33 34-37"),"8-17 21-33 34-41");}
#[test] fn lesson_27(){assert_eq!(solve("29-33 2-9 15-25 28-29 1-5 14-21"),"1-9 14-25 28-33");}
#[test] fn lesson_28(){assert_eq!(solve("36-41 9-17 22-33 35-37 8-13 21-29 34-45"),"8-17 21-33 34-45");}
#[test] fn lesson_29(){assert_eq!(solve("3-9 16-25 29-41 2-5 15-21 28-37 1-13 14-17"),"1-13 14-25 28-41");}
#[test] fn lesson_30(){assert_eq!(solve("10-17 23-33 36-37"),"10-17 23-33 36-37");}
#[test] fn lesson_31(){assert_eq!(solve("17-25 30-41 3-5 16-21"),"3-5 16-25 30-41");}
#[test] fn lesson_32(){assert_eq!(solve("24-33 37-49 10-13 23-29 36-45"),"10-13 23-33 36-49");}
#[test] fn lesson_33(){assert_eq!(solve("31-41 4-5 17-21 30-37 3-13 16-17"),"3-13 16-21 30-41");}
#[test] fn lesson_34(){assert_eq!(solve("38-49 11-13 24-29 37-45 10-21 23-25 36-41"),"10-21 23-29 36-49");}
#[test] fn lesson_35(){assert_eq!(solve("5-17 18-21 31-37 4-13 17-29 30-33 3-9 16-25"),"3-29 30-37");}
#[test] fn lesson_36(){assert_eq!(solve("12-13 25-29 38-45"),"12-13 25-29 38-45");}
#[test] fn lesson_37(){assert_eq!(solve("19-21 32-37 5-13 18-29"),"5-13 18-29 32-37");}
#[test] fn lesson_38(){assert_eq!(solve("26-29 39-45 12-21 25-37 38-41"),"12-21 25-37 38-45");}
#[test] fn lesson_39(){assert_eq!(solve("33-37 6-13 19-29 32-33 5-9 18-25"),"5-13 18-29 32-37");}
#[test] fn lesson_40(){assert_eq!(solve("0-5 13-21 26-37 39-41 12-17 25-33 38-49"),"0-5 12-21 25-37 38-49");}
#[test] fn lesson_41(){assert_eq!(solve("7-13 20-29 33-45 6-9 19-25 32-41 5-17 18-21"),"5-17 18-29 32-45");}
#[test] fn lesson_42(){assert_eq!(solve("14-21 27-37 0-1"),"0-1 14-21 27-37");}
#[test] fn lesson_43(){assert_eq!(solve("21-29 34-45 7-9 20-25"),"7-9 20-29 34-45");}
#[test] fn lesson_44(){assert_eq!(solve("28-37 1-13 14-17 27-33 0-9"),"0-13 14-17 27-37");}
#[test] fn lesson_45(){assert_eq!(solve("35-45 8-9 21-25 34-41 7-17 20-21"),"7-17 20-25 34-45");}
#[test] fn lesson_46(){assert_eq!(solve("2-13 15-17 28-33 1-9 14-25 27-29 0-5"),"0-13 14-25 27-33");}
#[test] fn lesson_47(){assert_eq!(solve("9-21 22-25 35-41 8-17 21-33 34-37 7-13 20-29"),"7-33 34-41");}
#[test] fn lesson_48(){assert_eq!(solve("16-17 29-33 2-9"),"2-9 16-17 29-33");}
#[test] fn lesson_49(){assert_eq!(solve("23-25 36-41 9-17 22-33"),"9-17 22-33 36-41");}
#[test] fn lesson_50(){assert_eq!(solve("30-33 3-9 16-25 29-41 2-5"),"2-9 16-25 29-41");}
#[test] fn lesson_51(){assert_eq!(solve("37-41 10-17 23-33 36-37 9-13 22-29"),"9-17 22-33 36-41");}
#[test] fn lesson_52(){assert_eq!(solve("4-9 17-25 30-41 3-5 16-21 29-37 2-13"),"2-13 16-25 29-41");}
#[test] fn lesson_53(){assert_eq!(solve("11-17 24-33 37-49 10-13 23-29 36-45 9-21 22-25"),"9-21 22-33 36-49");}
#[test] fn lesson_54(){assert_eq!(solve("18-25 31-41 4-5"),"4-5 18-25 31-41");}
#[test] fn lesson_55(){assert_eq!(solve("25-33 38-49 11-13 24-29"),"11-13 24-33 38-49");}
#[test] fn lesson_56(){assert_eq!(solve("32-41 5-17 18-21 31-37 4-13"),"4-17 18-21 31-41");}
#[test] fn lesson_57(){assert_eq!(solve("39-49 12-13 25-29 38-45 11-21 24-25"),"11-21 24-29 38-49");}
#[test] fn lesson_58(){assert_eq!(solve("6-17 19-21 32-37 5-13 18-29 31-33 4-9"),"4-17 18-29 31-37");}
#[test] fn lesson_59(){assert_eq!(solve("13-25 26-29 39-45 12-21 25-37 38-41 11-17 24-33"),"11-37 38-45");}
#[test] fn lesson_60(){assert_eq!(solve("20-21 33-37 6-13"),"6-13 20-21 33-37");}
#[test] fn lesson_61(){assert_eq!(solve("27-29 0-5 13-21 26-37"),"0-5 13-21 26-37");}
#[test] fn lesson_62(){assert_eq!(solve("34-37 7-13 20-29 33-45 6-9"),"6-13 20-29 33-45");}
#[test] fn lesson_63(){assert_eq!(solve("1-5 14-21 27-37 0-1 13-17 26-33"),"0-5 13-21 26-37");}
#[test] fn lesson_64(){assert_eq!(solve("8-13 21-29 34-45 7-9 20-25 33-41 6-17"),"6-17 20-29 33-45");}
#[test] fn lesson_65(){assert_eq!(solve("15-21 28-37 1-13 14-17 27-33 0-9 13-25 26-29"),"0-25 26-37");}
#[test] fn lesson_66(){assert_eq!(solve("22-29 35-45 8-9"),"8-9 22-29 35-45");}
#[test] fn lesson_67(){assert_eq!(solve("29-37 2-13 15-17 28-33"),"2-13 15-17 28-37");}
#[test] fn lesson_68(){assert_eq!(solve("36-45 9-21 22-25 35-41 8-17"),"8-21 22-25 35-45");}
#[test] fn lesson_69(){assert_eq!(solve("3-13 16-17 29-33 2-9 15-25 28-29"),"2-13 15-25 28-33");}
#[test] fn lesson_70(){assert_eq!(solve("10-21 23-25 36-41 9-17 22-33 35-37 8-13"),"8-21 22-33 35-41");}
#[test] fn lesson_71(){assert_eq!(solve("17-29 30-33 3-9 16-25 29-41 2-5 15-21 28-37"),"2-9 15-41");}
#[test] fn lesson_72(){assert_eq!(solve("24-25 37-41 10-17"),"10-17 24-25 37-41");}
#[test] fn lesson_73(){assert_eq!(solve("31-33 4-9 17-25 30-41"),"4-9 17-25 30-41");}
#[test] fn lesson_74(){assert_eq!(solve("38-41 11-17 24-33 37-49 10-13"),"10-17 24-33 37-49");}
#[test] fn lesson_75(){assert_eq!(solve("5-9 18-25 31-41 4-5 17-21 30-37"),"4-9 17-25 30-41");}
#[test] fn lesson_76(){assert_eq!(solve("12-17 25-33 38-49 11-13 24-29 37-45 10-21"),"10-21 24-33 37-49");}
#[test] fn lesson_77(){assert_eq!(solve("19-25 32-41 5-17 18-21 31-37 4-13 17-29 30-33"),"4-29 30-41");}
#[test] fn lesson_78(){assert_eq!(solve("26-33 39-49 12-13"),"12-13 26-33 39-49");}
#[test] fn lesson_79(){assert_eq!(solve("33-41 6-17 19-21 32-37"),"6-17 19-21 32-41");}
#[test] fn lesson_80(){assert_eq!(solve("0-9 13-25 26-29 39-45 12-21"),"0-9 12-25 26-29 39-45");}
#[test] fn lesson_81(){assert_eq!(solve("7-17 20-21 33-37 6-13 19-29 32-33"),"6-17 19-29 32-37");}
#[test] fn lesson_82(){assert_eq!(solve("14-25 27-29 0-5 13-21 26-37 39-41 12-17"),"0-5 12-25 26-37 39-41");}
#[test] fn lesson_83(){assert_eq!(solve("21-33 34-37 7-13 20-29 33-45 6-9 19-25 32-41"),"6-13 19-45");}
#[test] fn lesson_84(){assert_eq!(solve("28-29 1-5 14-21"),"1-5 14-21 28-29");}
#[test] fn lesson_85(){assert_eq!(solve("35-37 8-13 21-29 34-45"),"8-13 21-29 34-45");}
#[test] fn lesson_86(){assert_eq!(solve("2-5 15-21 28-37 1-13 14-17"),"1-13 14-21 28-37");}
#[test] fn lesson_87(){assert_eq!(solve("9-13 22-29 35-45 8-9 21-25 34-41"),"8-13 21-29 34-45");}
#[test] fn lesson_88(){assert_eq!(solve("16-21 29-37 2-13 15-17 28-33 1-9 14-25"),"1-13 14-25 28-37");}
#[test] fn lesson_89(){assert_eq!(solve("23-29 36-45 9-21 22-25 35-41 8-17 21-33 34-37"),"8-33 34-45");}
#[test] fn lesson_90(){assert_eq!(solve("30-37 3-13 16-17"),"3-13 16-17 30-37");}
#[test] fn lesson_91(){assert_eq!(solve("37-45 10-21 23-25 36-41"),"10-21 23-25 36-45");}
#[test] fn lesson_92(){assert_eq!(solve("4-13 17-29 30-33 3-9 16-25"),"3-13 16-29 30-33");}
#[test] fn lesson_93(){assert_eq!(solve("11-21 24-25 37-41 10-17 23-33 36-37"),"10-21 23-33 36-41");}
#[test] fn lesson_94(){assert_eq!(solve("18-29 31-33 4-9 17-25 30-41 3-5 16-21"),"3-9 16-29 30-41");}
#[test] fn lesson_95(){assert_eq!(solve("25-37 38-41 11-17 24-33 37-49 10-13 23-29 36-45"),"10-17 23-49");}
#[test] fn lesson_96(){assert_eq!(solve("32-33 5-9 18-25"),"5-9 18-25 32-33");}
#[test] fn lesson_97(){assert_eq!(solve("39-41 12-17 25-33 38-49"),"12-17 25-33 38-49");}
#[test] fn lesson_98(){assert_eq!(solve("6-9 19-25 32-41 5-17 18-21"),"5-17 18-25 32-41");}
#[test] fn lesson_99(){assert_eq!(solve("13-17 26-33 39-49 12-13 25-29 38-45"),"12-17 25-33 38-49");}