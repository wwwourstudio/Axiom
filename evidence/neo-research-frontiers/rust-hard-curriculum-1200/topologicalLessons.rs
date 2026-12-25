fn solve(input:&str)->String{use std::collections::{BTreeMap,BTreeSet};let mut adj=BTreeMap::<String,BTreeSet<String>>::new();let mut indeg=BTreeMap::<String,usize>::new();for edge in input.split_whitespace(){let Some((u,v))=edge.split_once('>')else{return "invalid".into()};indeg.entry(u.into()).or_insert(0);indeg.entry(v.into()).or_insert(0);if adj.entry(u.into()).or_default().insert(v.into()){*indeg.get_mut(v).unwrap()+=1;}}let mut ready:BTreeSet<String>=indeg.iter().filter(|(_,d)|**d==0).map(|(k,_)|k.clone()).collect();let mut order=Vec::new();while let Some(u)=ready.pop_first(){for v in adj.get(&u).into_iter().flatten(){let d=indeg.get_mut(v).unwrap();*d-=1;if *d==0{ready.insert(v.clone());}}order.push(u);}if order.len()!=indeg.len(){"cycle".into()}else{order.join(" ")}}
#[test] fn lesson_0(){assert_eq!(solve("P0>Q0 Q0>S0 P0>R0 R0>T0 S0>T0 T0>P0"),"cycle");}
#[test] fn lesson_1(){assert_eq!(solve("P1>Q1 Q1>S1 P1>R1 R1>T1"),"P1 Q1 R1 S1 T1");}
#[test] fn lesson_2(){assert_eq!(solve("P2>Q2 Q2>S2 P2>R2 R2>T2"),"P2 Q2 R2 S2 T2");}
#[test] fn lesson_3(){assert_eq!(solve("P3>Q3 Q3>S3 P3>R3 R3>T3 S3>T3"),"P3 Q3 R3 S3 T3");}
#[test] fn lesson_4(){assert_eq!(solve("P4>Q4 Q4>S4 P4>R4 R4>T4 T4>P4"),"cycle");}
#[test] fn lesson_5(){assert_eq!(solve("P5>Q5 Q5>S5 P5>R5 R5>T5"),"P5 Q5 R5 S5 T5");}
#[test] fn lesson_6(){assert_eq!(solve("P6>Q6 Q6>S6 P6>R6 R6>T6 S6>T6"),"P6 Q6 R6 S6 T6");}
#[test] fn lesson_7(){assert_eq!(solve("P7>Q7 Q7>S7 P7>R7 R7>T7"),"P7 Q7 R7 S7 T7");}
#[test] fn lesson_8(){assert_eq!(solve("P8>Q8 Q8>S8 P8>R8 R8>T8 T8>P8"),"cycle");}
#[test] fn lesson_9(){assert_eq!(solve("P9>Q9 Q9>S9 P9>R9 R9>T9 S9>T9"),"P9 Q9 R9 S9 T9");}
#[test] fn lesson_10(){assert_eq!(solve("P10>Q10 Q10>S10 P10>R10 R10>T10"),"P10 Q10 R10 S10 T10");}
#[test] fn lesson_11(){assert_eq!(solve("P11>Q11 Q11>S11 P11>R11 R11>T11"),"P11 Q11 R11 S11 T11");}
#[test] fn lesson_12(){assert_eq!(solve("P12>Q12 Q12>S12 P12>R12 R12>T12 S12>T12 T12>P12"),"cycle");}
#[test] fn lesson_13(){assert_eq!(solve("P13>Q13 Q13>S13 P13>R13 R13>T13"),"P13 Q13 R13 S13 T13");}
#[test] fn lesson_14(){assert_eq!(solve("P14>Q14 Q14>S14 P14>R14 R14>T14"),"P14 Q14 R14 S14 T14");}
#[test] fn lesson_15(){assert_eq!(solve("P15>Q15 Q15>S15 P15>R15 R15>T15 S15>T15"),"P15 Q15 R15 S15 T15");}
#[test] fn lesson_16(){assert_eq!(solve("P16>Q16 Q16>S16 P16>R16 R16>T16 T16>P16"),"cycle");}
#[test] fn lesson_17(){assert_eq!(solve("P17>Q17 Q17>S17 P17>R17 R17>T17"),"P17 Q17 R17 S17 T17");}
#[test] fn lesson_18(){assert_eq!(solve("P18>Q18 Q18>S18 P18>R18 R18>T18 S18>T18"),"P18 Q18 R18 S18 T18");}
#[test] fn lesson_19(){assert_eq!(solve("P19>Q19 Q19>S19 P19>R19 R19>T19"),"P19 Q19 R19 S19 T19");}
#[test] fn lesson_20(){assert_eq!(solve("P20>Q20 Q20>S20 P20>R20 R20>T20 T20>P20"),"cycle");}
#[test] fn lesson_21(){assert_eq!(solve("P21>Q21 Q21>S21 P21>R21 R21>T21 S21>T21"),"P21 Q21 R21 S21 T21");}
#[test] fn lesson_22(){assert_eq!(solve("P22>Q22 Q22>S22 P22>R22 R22>T22"),"P22 Q22 R22 S22 T22");}
#[test] fn lesson_23(){assert_eq!(solve("P23>Q23 Q23>S23 P23>R23 R23>T23"),"P23 Q23 R23 S23 T23");}
#[test] fn lesson_24(){assert_eq!(solve("P24>Q24 Q24>S24 P24>R24 R24>T24 S24>T24 T24>P24"),"cycle");}
#[test] fn lesson_25(){assert_eq!(solve("P25>Q25 Q25>S25 P25>R25 R25>T25"),"P25 Q25 R25 S25 T25");}
#[test] fn lesson_26(){assert_eq!(solve("P26>Q26 Q26>S26 P26>R26 R26>T26"),"P26 Q26 R26 S26 T26");}
#[test] fn lesson_27(){assert_eq!(solve("P27>Q27 Q27>S27 P27>R27 R27>T27 S27>T27"),"P27 Q27 R27 S27 T27");}
#[test] fn lesson_28(){assert_eq!(solve("P28>Q28 Q28>S28 P28>R28 R28>T28 T28>P28"),"cycle");}
#[test] fn lesson_29(){assert_eq!(solve("P29>Q29 Q29>S29 P29>R29 R29>T29"),"P29 Q29 R29 S29 T29");}
#[test] fn lesson_30(){assert_eq!(solve("P30>Q30 Q30>S30 P30>R30 R30>T30 S30>T30"),"P30 Q30 R30 S30 T30");}
#[test] fn lesson_31(){assert_eq!(solve("P31>Q31 Q31>S31 P31>R31 R31>T31"),"P31 Q31 R31 S31 T31");}
#[test] fn lesson_32(){assert_eq!(solve("P32>Q32 Q32>S32 P32>R32 R32>T32 T32>P32"),"cycle");}
#[test] fn lesson_33(){assert_eq!(solve("P33>Q33 Q33>S33 P33>R33 R33>T33 S33>T33"),"P33 Q33 R33 S33 T33");}
#[test] fn lesson_34(){assert_eq!(solve("P34>Q34 Q34>S34 P34>R34 R34>T34"),"P34 Q34 R34 S34 T34");}
#[test] fn lesson_35(){assert_eq!(solve("P35>Q35 Q35>S35 P35>R35 R35>T35"),"P35 Q35 R35 S35 T35");}
#[test] fn lesson_36(){assert_eq!(solve("P36>Q36 Q36>S36 P36>R36 R36>T36 S36>T36 T36>P36"),"cycle");}
#[test] fn lesson_37(){assert_eq!(solve("P37>Q37 Q37>S37 P37>R37 R37>T37"),"P37 Q37 R37 S37 T37");}
#[test] fn lesson_38(){assert_eq!(solve("P38>Q38 Q38>S38 P38>R38 R38>T38"),"P38 Q38 R38 S38 T38");}
#[test] fn lesson_39(){assert_eq!(solve("P39>Q39 Q39>S39 P39>R39 R39>T39 S39>T39"),"P39 Q39 R39 S39 T39");}
#[test] fn lesson_40(){assert_eq!(solve("P40>Q40 Q40>S40 P40>R40 R40>T40 T40>P40"),"cycle");}
#[test] fn lesson_41(){assert_eq!(solve("P41>Q41 Q41>S41 P41>R41 R41>T41"),"P41 Q41 R41 S41 T41");}
#[test] fn lesson_42(){assert_eq!(solve("P42>Q42 Q42>S42 P42>R42 R42>T42 S42>T42"),"P42 Q42 R42 S42 T42");}
#[test] fn lesson_43(){assert_eq!(solve("P43>Q43 Q43>S43 P43>R43 R43>T43"),"P43 Q43 R43 S43 T43");}
#[test] fn lesson_44(){assert_eq!(solve("P44>Q44 Q44>S44 P44>R44 R44>T44 T44>P44"),"cycle");}
#[test] fn lesson_45(){assert_eq!(solve("P45>Q45 Q45>S45 P45>R45 R45>T45 S45>T45"),"P45 Q45 R45 S45 T45");}
#[test] fn lesson_46(){assert_eq!(solve("P46>Q46 Q46>S46 P46>R46 R46>T46"),"P46 Q46 R46 S46 T46");}
#[test] fn lesson_47(){assert_eq!(solve("P47>Q47 Q47>S47 P47>R47 R47>T47"),"P47 Q47 R47 S47 T47");}
#[test] fn lesson_48(){assert_eq!(solve("P48>Q48 Q48>S48 P48>R48 R48>T48 S48>T48 T48>P48"),"cycle");}
#[test] fn lesson_49(){assert_eq!(solve("P49>Q49 Q49>S49 P49>R49 R49>T49"),"P49 Q49 R49 S49 T49");}
#[test] fn lesson_50(){assert_eq!(solve("P50>Q50 Q50>S50 P50>R50 R50>T50"),"P50 Q50 R50 S50 T50");}
#[test] fn lesson_51(){assert_eq!(solve("P51>Q51 Q51>S51 P51>R51 R51>T51 S51>T51"),"P51 Q51 R51 S51 T51");}
#[test] fn lesson_52(){assert_eq!(solve("P52>Q52 Q52>S52 P52>R52 R52>T52 T52>P52"),"cycle");}
#[test] fn lesson_53(){assert_eq!(solve("P53>Q53 Q53>S53 P53>R53 R53>T53"),"P53 Q53 R53 S53 T53");}
#[test] fn lesson_54(){assert_eq!(solve("P54>Q54 Q54>S54 P54>R54 R54>T54 S54>T54"),"P54 Q54 R54 S54 T54");}
#[test] fn lesson_55(){assert_eq!(solve("P55>Q55 Q55>S55 P55>R55 R55>T55"),"P55 Q55 R55 S55 T55");}
#[test] fn lesson_56(){assert_eq!(solve("P56>Q56 Q56>S56 P56>R56 R56>T56 T56>P56"),"cycle");}
#[test] fn lesson_57(){assert_eq!(solve("P57>Q57 Q57>S57 P57>R57 R57>T57 S57>T57"),"P57 Q57 R57 S57 T57");}
#[test] fn lesson_58(){assert_eq!(solve("P58>Q58 Q58>S58 P58>R58 R58>T58"),"P58 Q58 R58 S58 T58");}
#[test] fn lesson_59(){assert_eq!(solve("P59>Q59 Q59>S59 P59>R59 R59>T59"),"P59 Q59 R59 S59 T59");}
#[test] fn lesson_60(){assert_eq!(solve("P60>Q60 Q60>S60 P60>R60 R60>T60 S60>T60 T60>P60"),"cycle");}
#[test] fn lesson_61(){assert_eq!(solve("P61>Q61 Q61>S61 P61>R61 R61>T61"),"P61 Q61 R61 S61 T61");}
#[test] fn lesson_62(){assert_eq!(solve("P62>Q62 Q62>S62 P62>R62 R62>T62"),"P62 Q62 R62 S62 T62");}
#[test] fn lesson_63(){assert_eq!(solve("P63>Q63 Q63>S63 P63>R63 R63>T63 S63>T63"),"P63 Q63 R63 S63 T63");}
#[test] fn lesson_64(){assert_eq!(solve("P64>Q64 Q64>S64 P64>R64 R64>T64 T64>P64"),"cycle");}
#[test] fn lesson_65(){assert_eq!(solve("P65>Q65 Q65>S65 P65>R65 R65>T65"),"P65 Q65 R65 S65 T65");}
#[test] fn lesson_66(){assert_eq!(solve("P66>Q66 Q66>S66 P66>R66 R66>T66 S66>T66"),"P66 Q66 R66 S66 T66");}
#[test] fn lesson_67(){assert_eq!(solve("P67>Q67 Q67>S67 P67>R67 R67>T67"),"P67 Q67 R67 S67 T67");}
#[test] fn lesson_68(){assert_eq!(solve("P68>Q68 Q68>S68 P68>R68 R68>T68 T68>P68"),"cycle");}
#[test] fn lesson_69(){assert_eq!(solve("P69>Q69 Q69>S69 P69>R69 R69>T69 S69>T69"),"P69 Q69 R69 S69 T69");}
#[test] fn lesson_70(){assert_eq!(solve("P70>Q70 Q70>S70 P70>R70 R70>T70"),"P70 Q70 R70 S70 T70");}
#[test] fn lesson_71(){assert_eq!(solve("P71>Q71 Q71>S71 P71>R71 R71>T71"),"P71 Q71 R71 S71 T71");}
#[test] fn lesson_72(){assert_eq!(solve("P72>Q72 Q72>S72 P72>R72 R72>T72 S72>T72 T72>P72"),"cycle");}
#[test] fn lesson_73(){assert_eq!(solve("P73>Q73 Q73>S73 P73>R73 R73>T73"),"P73 Q73 R73 S73 T73");}
#[test] fn lesson_74(){assert_eq!(solve("P74>Q74 Q74>S74 P74>R74 R74>T74"),"P74 Q74 R74 S74 T74");}
#[test] fn lesson_75(){assert_eq!(solve("P75>Q75 Q75>S75 P75>R75 R75>T75 S75>T75"),"P75 Q75 R75 S75 T75");}
#[test] fn lesson_76(){assert_eq!(solve("P76>Q76 Q76>S76 P76>R76 R76>T76 T76>P76"),"cycle");}
#[test] fn lesson_77(){assert_eq!(solve("P77>Q77 Q77>S77 P77>R77 R77>T77"),"P77 Q77 R77 S77 T77");}
#[test] fn lesson_78(){assert_eq!(solve("P78>Q78 Q78>S78 P78>R78 R78>T78 S78>T78"),"P78 Q78 R78 S78 T78");}
#[test] fn lesson_79(){assert_eq!(solve("P79>Q79 Q79>S79 P79>R79 R79>T79"),"P79 Q79 R79 S79 T79");}
#[test] fn lesson_80(){assert_eq!(solve("P80>Q80 Q80>S80 P80>R80 R80>T80 T80>P80"),"cycle");}
#[test] fn lesson_81(){assert_eq!(solve("P81>Q81 Q81>S81 P81>R81 R81>T81 S81>T81"),"P81 Q81 R81 S81 T81");}
#[test] fn lesson_82(){assert_eq!(solve("P82>Q82 Q82>S82 P82>R82 R82>T82"),"P82 Q82 R82 S82 T82");}
#[test] fn lesson_83(){assert_eq!(solve("P83>Q83 Q83>S83 P83>R83 R83>T83"),"P83 Q83 R83 S83 T83");}
#[test] fn lesson_84(){assert_eq!(solve("P84>Q84 Q84>S84 P84>R84 R84>T84 S84>T84 T84>P84"),"cycle");}
#[test] fn lesson_85(){assert_eq!(solve("P85>Q85 Q85>S85 P85>R85 R85>T85"),"P85 Q85 R85 S85 T85");}
#[test] fn lesson_86(){assert_eq!(solve("P86>Q86 Q86>S86 P86>R86 R86>T86"),"P86 Q86 R86 S86 T86");}
#[test] fn lesson_87(){assert_eq!(solve("P87>Q87 Q87>S87 P87>R87 R87>T87 S87>T87"),"P87 Q87 R87 S87 T87");}
#[test] fn lesson_88(){assert_eq!(solve("P88>Q88 Q88>S88 P88>R88 R88>T88 T88>P88"),"cycle");}
#[test] fn lesson_89(){assert_eq!(solve("P89>Q89 Q89>S89 P89>R89 R89>T89"),"P89 Q89 R89 S89 T89");}
#[test] fn lesson_90(){assert_eq!(solve("P90>Q90 Q90>S90 P90>R90 R90>T90 S90>T90"),"P90 Q90 R90 S90 T90");}
#[test] fn lesson_91(){assert_eq!(solve("P91>Q91 Q91>S91 P91>R91 R91>T91"),"P91 Q91 R91 S91 T91");}
#[test] fn lesson_92(){assert_eq!(solve("P92>Q92 Q92>S92 P92>R92 R92>T92 T92>P92"),"cycle");}
#[test] fn lesson_93(){assert_eq!(solve("P93>Q93 Q93>S93 P93>R93 R93>T93 S93>T93"),"P93 Q93 R93 S93 T93");}
#[test] fn lesson_94(){assert_eq!(solve("P94>Q94 Q94>S94 P94>R94 R94>T94"),"P94 Q94 R94 S94 T94");}
#[test] fn lesson_95(){assert_eq!(solve("P95>Q95 Q95>S95 P95>R95 R95>T95"),"P95 Q95 R95 S95 T95");}
#[test] fn lesson_96(){assert_eq!(solve("P96>Q96 Q96>S96 P96>R96 R96>T96 S96>T96 T96>P96"),"cycle");}
#[test] fn lesson_97(){assert_eq!(solve("P97>Q97 Q97>S97 P97>R97 R97>T97"),"P97 Q97 R97 S97 T97");}
#[test] fn lesson_98(){assert_eq!(solve("P98>Q98 Q98>S98 P98>R98 R98>T98"),"P98 Q98 R98 S98 T98");}
#[test] fn lesson_99(){assert_eq!(solve("P99>Q99 Q99>S99 P99>R99 R99>T99 S99>T99"),"P99 Q99 R99 S99 T99");}