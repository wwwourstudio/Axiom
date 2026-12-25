fn solve(input: &str) -> String { let mut v:Vec<i64>=input.split_whitespace().map(|x|x.parse().unwrap()).collect(); v.sort_unstable(); let n=v.len(); if n==0{return "none".into()} if n%2==1 {v[n/2].to_string()} else {let z=v[n/2-1] as i128+v[n/2] as i128; if z%2==0 {(z/2).to_string()} else {format!("{}{}.5",if z<0{"-"}else{""},z.abs()/2)}} }
#[test] fn lesson_0(){ assert_eq!(solve("-50"),"-50"); }
#[test] fn lesson_1(){ assert_eq!(solve("-33 -20"),"-26.5"); }
#[test] fn lesson_2(){ assert_eq!(solve("-16 -3 10"),"-3"); }
#[test] fn lesson_3(){ assert_eq!(solve("1 14 27 40"),"20.5"); }
#[test] fn lesson_4(){ assert_eq!(solve("18 31 44 -44 -31"),"18"); }
#[test] fn lesson_5(){ assert_eq!(solve("35 48 -40 -27 -14 -1"),"-7.5"); }
#[test] fn lesson_6(){ assert_eq!(solve("-49 -36 -23 -10 3 16 29"),"-10"); }
#[test] fn lesson_7(){ assert_eq!(solve("-32 -19 -6 7 20 33 46 -42"),"0.5"); }
#[test] fn lesson_8(){ assert_eq!(solve("-15 -2 11 24 37 50 -38 -25 -12"),"-2"); }
#[test] fn lesson_9(){ assert_eq!(solve("2 15 28 41 -47 -34 -21 -8 5 18"),"3.5"); }
#[test] fn lesson_10(){ assert_eq!(solve("19"),"19"); }
#[test] fn lesson_11(){ assert_eq!(solve("36 49"),"42.5"); }
#[test] fn lesson_12(){ assert_eq!(solve("-48 -35 -22"),"-35"); }
#[test] fn lesson_13(){ assert_eq!(solve("-31 -18 -5 8"),"-11.5"); }
#[test] fn lesson_14(){ assert_eq!(solve("-14 -1 12 25 38"),"12"); }
#[test] fn lesson_15(){ assert_eq!(solve("3 16 29 42 -46 -33"),"9.5"); }
#[test] fn lesson_16(){ assert_eq!(solve("20 33 46 -42 -29 -16 -3"),"-3"); }
#[test] fn lesson_17(){ assert_eq!(solve("37 50 -38 -25 -12 1 14 27"),"7.5"); }
#[test] fn lesson_18(){ assert_eq!(solve("-47 -34 -21 -8 5 18 31 44 -44"),"-8"); }
#[test] fn lesson_19(){ assert_eq!(solve("-30 -17 -4 9 22 35 48 -40 -27 -14"),"-9"); }
#[test] fn lesson_20(){ assert_eq!(solve("-13"),"-13"); }
#[test] fn lesson_21(){ assert_eq!(solve("4 17"),"10.5"); }
#[test] fn lesson_22(){ assert_eq!(solve("21 34 47"),"34"); }
#[test] fn lesson_23(){ assert_eq!(solve("38 -50 -37 -24"),"-30.5"); }
#[test] fn lesson_24(){ assert_eq!(solve("-46 -33 -20 -7 6"),"-20"); }
#[test] fn lesson_25(){ assert_eq!(solve("-29 -16 -3 10 23 36"),"3.5"); }
#[test] fn lesson_26(){ assert_eq!(solve("-12 1 14 27 40 -48 -35"),"1"); }
#[test] fn lesson_27(){ assert_eq!(solve("5 18 31 44 -44 -31 -18 -5"),"0"); }
#[test] fn lesson_28(){ assert_eq!(solve("22 35 48 -40 -27 -14 -1 12 25"),"12"); }
#[test] fn lesson_29(){ assert_eq!(solve("39 -49 -36 -23 -10 3 16 29 42 -46"),"-3.5"); }
#[test] fn lesson_30(){ assert_eq!(solve("-45"),"-45"); }
#[test] fn lesson_31(){ assert_eq!(solve("-28 -15"),"-21.5"); }
#[test] fn lesson_32(){ assert_eq!(solve("-11 2 15"),"2"); }
#[test] fn lesson_33(){ assert_eq!(solve("6 19 32 45"),"25.5"); }
#[test] fn lesson_34(){ assert_eq!(solve("23 36 49 -39 -26"),"23"); }
#[test] fn lesson_35(){ assert_eq!(solve("40 -48 -35 -22 -9 4"),"-15.5"); }
#[test] fn lesson_36(){ assert_eq!(solve("-44 -31 -18 -5 8 21 34"),"-5"); }
#[test] fn lesson_37(){ assert_eq!(solve("-27 -14 -1 12 25 38 -50 -37"),"-7.5"); }
#[test] fn lesson_38(){ assert_eq!(solve("-10 3 16 29 42 -46 -33 -20 -7"),"-7"); }
#[test] fn lesson_39(){ assert_eq!(solve("7 20 33 46 -42 -29 -16 -3 10 23"),"8.5"); }
#[test] fn lesson_40(){ assert_eq!(solve("24"),"24"); }
#[test] fn lesson_41(){ assert_eq!(solve("41 -47"),"-3"); }
#[test] fn lesson_42(){ assert_eq!(solve("-43 -30 -17"),"-30"); }
#[test] fn lesson_43(){ assert_eq!(solve("-26 -13 0 13"),"-6.5"); }
#[test] fn lesson_44(){ assert_eq!(solve("-9 4 17 30 43"),"17"); }
#[test] fn lesson_45(){ assert_eq!(solve("8 21 34 47 -41 -28"),"14.5"); }
#[test] fn lesson_46(){ assert_eq!(solve("25 38 -50 -37 -24 -11 2"),"-11"); }
#[test] fn lesson_47(){ assert_eq!(solve("42 -46 -33 -20 -7 6 19 32"),"-0.5"); }
#[test] fn lesson_48(){ assert_eq!(solve("-42 -29 -16 -3 10 23 36 49 -39"),"-3"); }
#[test] fn lesson_49(){ assert_eq!(solve("-25 -12 1 14 27 40 -48 -35 -22 -9"),"-10.5"); }
#[test] fn lesson_50(){ assert_eq!(solve("-8"),"-8"); }
#[test] fn lesson_51(){ assert_eq!(solve("9 22"),"15.5"); }
#[test] fn lesson_52(){ assert_eq!(solve("26 39 -49"),"26"); }
#[test] fn lesson_53(){ assert_eq!(solve("43 -45 -32 -19"),"-25.5"); }
#[test] fn lesson_54(){ assert_eq!(solve("-41 -28 -15 -2 11"),"-15"); }
#[test] fn lesson_55(){ assert_eq!(solve("-24 -11 2 15 28 41"),"8.5"); }
#[test] fn lesson_56(){ assert_eq!(solve("-7 6 19 32 45 -43 -30"),"6"); }
#[test] fn lesson_57(){ assert_eq!(solve("10 23 36 49 -39 -26 -13 0"),"5"); }
#[test] fn lesson_58(){ assert_eq!(solve("27 40 -48 -35 -22 -9 4 17 30"),"4"); }
#[test] fn lesson_59(){ assert_eq!(solve("44 -44 -31 -18 -5 8 21 34 47 -41"),"1.5"); }
#[test] fn lesson_60(){ assert_eq!(solve("-40"),"-40"); }
#[test] fn lesson_61(){ assert_eq!(solve("-23 -10"),"-16.5"); }
#[test] fn lesson_62(){ assert_eq!(solve("-6 7 20"),"7"); }
#[test] fn lesson_63(){ assert_eq!(solve("11 24 37 50"),"30.5"); }
#[test] fn lesson_64(){ assert_eq!(solve("28 41 -47 -34 -21"),"-21"); }
#[test] fn lesson_65(){ assert_eq!(solve("45 -43 -30 -17 -4 9"),"-10.5"); }
#[test] fn lesson_66(){ assert_eq!(solve("-39 -26 -13 0 13 26 39"),"0"); }
#[test] fn lesson_67(){ assert_eq!(solve("-22 -9 4 17 30 43 -45 -32"),"-2.5"); }
#[test] fn lesson_68(){ assert_eq!(solve("-5 8 21 34 47 -41 -28 -15 -2"),"-2"); }
#[test] fn lesson_69(){ assert_eq!(solve("12 25 38 -50 -37 -24 -11 2 15 28"),"7"); }
#[test] fn lesson_70(){ assert_eq!(solve("29"),"29"); }
#[test] fn lesson_71(){ assert_eq!(solve("46 -42"),"2"); }
#[test] fn lesson_72(){ assert_eq!(solve("-38 -25 -12"),"-25"); }
#[test] fn lesson_73(){ assert_eq!(solve("-21 -8 5 18"),"-1.5"); }
#[test] fn lesson_74(){ assert_eq!(solve("-4 9 22 35 48"),"22"); }
#[test] fn lesson_75(){ assert_eq!(solve("13 26 39 -49 -36 -23"),"-5"); }
#[test] fn lesson_76(){ assert_eq!(solve("30 43 -45 -32 -19 -6 7"),"-6"); }
#[test] fn lesson_77(){ assert_eq!(solve("47 -41 -28 -15 -2 11 24 37"),"4.5"); }
#[test] fn lesson_78(){ assert_eq!(solve("-37 -24 -11 2 15 28 41 -47 -34"),"-11"); }
#[test] fn lesson_79(){ assert_eq!(solve("-20 -7 6 19 32 45 -43 -30 -17 -4"),"-5.5"); }
#[test] fn lesson_80(){ assert_eq!(solve("-3"),"-3"); }
#[test] fn lesson_81(){ assert_eq!(solve("14 27"),"20.5"); }
#[test] fn lesson_82(){ assert_eq!(solve("31 44 -44"),"31"); }
#[test] fn lesson_83(){ assert_eq!(solve("48 -40 -27 -14"),"-20.5"); }
#[test] fn lesson_84(){ assert_eq!(solve("-36 -23 -10 3 16"),"-10"); }
#[test] fn lesson_85(){ assert_eq!(solve("-19 -6 7 20 33 46"),"13.5"); }
#[test] fn lesson_86(){ assert_eq!(solve("-2 11 24 37 50 -38 -25"),"11"); }
#[test] fn lesson_87(){ assert_eq!(solve("15 28 41 -47 -34 -21 -8 5"),"-1.5"); }
#[test] fn lesson_88(){ assert_eq!(solve("32 45 -43 -30 -17 -4 9 22 35"),"9"); }
#[test] fn lesson_89(){ assert_eq!(solve("49 -39 -26 -13 0 13 26 39 -49 -36"),"-6.5"); }
#[test] fn lesson_90(){ assert_eq!(solve("-35"),"-35"); }
#[test] fn lesson_91(){ assert_eq!(solve("-18 -5"),"-11.5"); }
#[test] fn lesson_92(){ assert_eq!(solve("-1 12 25"),"12"); }
#[test] fn lesson_93(){ assert_eq!(solve("16 29 42 -46"),"22.5"); }
#[test] fn lesson_94(){ assert_eq!(solve("33 46 -42 -29 -16"),"-16"); }
#[test] fn lesson_95(){ assert_eq!(solve("50 -38 -25 -12 1 14"),"-5.5"); }
#[test] fn lesson_96(){ assert_eq!(solve("-34 -21 -8 5 18 31 44"),"5"); }
#[test] fn lesson_97(){ assert_eq!(solve("-17 -4 9 22 35 48 -40 -27"),"2.5"); }
#[test] fn lesson_98(){ assert_eq!(solve("0 13 26 39 -49 -36 -23 -10 3"),"0"); }
#[test] fn lesson_99(){ assert_eq!(solve("17 30 43 -45 -32 -19 -6 7 20 33"),"12"); }