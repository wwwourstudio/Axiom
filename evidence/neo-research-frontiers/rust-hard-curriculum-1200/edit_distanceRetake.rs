fn solve(s:&str)->String{let Some((a,b))=s.split_once('|')else{return "invalid".into()};let a=a.chars().collect::<Vec<_>>();let b=b.chars().collect::<Vec<_>>();let mut prev=(0..=b.len()).collect::<Vec<_>>();for (i,x)in a.iter().enumerate(){let mut row=vec![i+1;b.len()+1];for(j,y)in b.iter().enumerate(){row[j+1]=(row[j]+1).min(prev[j+1]+1).min(prev[j]+usize::from(x!=y));}prev=row;}prev[b.len()].to_string()}
#[test] fn original(){assert_eq!(solve("kitten|sitting"),"3");
assert_eq!(solve("|abc"),"3");
assert_eq!(solve("same|same"),"0");}