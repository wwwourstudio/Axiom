// Axiom academy capacity experiment. Synthetic assumptions, not real JEPA or agent training.
// Author: Uncle Ted. Model of controlled school throughput, equal budget.
export function simulate(seed, opt) {
  let x=seed>>>0; const rng=()=>{x=(Math.imul(x,1664525)+1013904223)>>>0;return x/4294967296;};
  const N=1000, K=5, CAP=4, COHORT=20, BUDGET=opt.budget??18000;
  const s=Array.from({length:N},(_,i)=>({i,skill:0.18+0.16*rng(),apt:0.7+0.6*rng(),pref:Math.floor(K*rng()),grade:0,failed:0,grad:false,retired:false,seen:new Set()}));
  let used=opt.peer?100*opt.certCost:0, masters=0, graduates=0, retired=0, coachCount=opt.peer?100:0;
  // Certified instructors are an assumed initial pool; no certification scores are manufactured.
  const thresholds=[.40,.52,.64,.75,.85,.92];
  let round=0;
  while(used<BUDGET && round<140) {
    let did=0;
    for(const a of s){
      if(a.grad||a.retired)continue;
      const cost=opt.peer?opt.peerCost+opt.overhead:1;
      if(used+cost>BUDGET)break;
      used+=cost; did++;
      const teaching=opt.peer?opt.peerQuality:1;
      const gain=.105*a.apt*teaching*(1-a.skill)*(0.6+0.8*rng());
      a.skill=Math.min(1,a.skill+gain);
      // Independent synthetic mastery score measured with noise; require retained underlying mastery too.
      const exam=a.skill+(rng()-.5)*.05;
      if(exam>=thresholds[a.grade] && a.skill>=thresholds[a.grade]-.01){
        a.grade++; a.failed=0;
        if(a.grade===5)masters++;
        if(a.grade===6){a.grad=true;graduates++;}
      }else if(++a.failed>=24){a.retired=true;retired++;}
    }
    if(!did)break;
    round++;
  }
  const majors=Array(K).fill(0); let alternateAdmissions=0;
  // Four available seats per specialty per 20-student cohort; alternate majors are modeled as eligible.
  for(let j=0;j<N;j+=COHORT){
    const seats=Array(K).fill(0);
    for(const a of s.slice(j,j+COHORT)){
      let major=a.pref; while(seats[major]>=CAP) major=(major+1)%K;
      if(major!==a.pref)alternateAdmissions++;
      seats[major]++; if(a.grad)majors[major]++;
    }
  }
  const completeTeams=Math.min(...majors.map(n=>Math.floor(n/CAP)));
  const tenAgentTeams=Math.min(...majors.map(n=>Math.floor(n/2)));
  // Sports proxy: repeated 10-person teams in a fixed 20-person class;
  // measure distinct teammates and fresh pair coverage, not skill transfer.
  let exposure=0;
  for(let j=0;j<N;j+=COHORT){
    const ids=Array.from({length:COHORT},(_,i)=>j+i);
    for(let game=0;game<8;game++){
      if(opt.rotate)for(let i=ids.length-1;i>0;i--){const t=Math.floor(rng()*(i+1));[ids[i],ids[t]]=[ids[t],ids[i]];}
      for(let k=0;k<COHORT;k+=10)for(let a=k;a<k+10;a++)for(let b=a+1;b<k+10;b++){s[ids[a]].seen.add(ids[b]);s[ids[b]].seen.add(ids[a]);}
    }
    for(let k=j;k<j+COHORT;k++)exposure+=s[k].seen.size;
  }
  return {used,graduates,masters,retired,completeTeams,tenAgentTeams,alternateAdmissions,majors,meanTeammates:exposure/N,coachCount};
}
export function experiment(){
 const result=[];
 for(const quality of [0.7,0.85,1.0,1.1]){
   for(const cost of [.5,.75,1]){
     const samples=[];
     for(let i=0;i<64;i++){const seed=12345+i*7919;const a=simulate(seed,{peer:false,rotate:false});const b=simulate(seed,{peer:true,rotate:true,peerQuality:quality,peerCost:cost,overhead:.1,certCost:10});samples.push({a,b});}
     const mean=(k,which)=>samples.reduce((n,s)=>n+s[which][k],0)/samples.length;
     result.push({quality,cost,baselineGrads:mean('graduates','a'),peerGrads:mean('graduates','b'),baselineTeams:mean('completeTeams','a'),peerTeams:mean('completeTeams','b'),baselineCost:mean('used','a'),peerCostUsed:mean('used','b'),tenAgentTeams:mean('tenAgentTeams','b'),alternateAdmissions:mean('alternateAdmissions','b'),baselineTeammates:mean('meanTeammates','a'),rotatingTeammates:mean('meanTeammates','b'),peerWins:samples.filter(s=>s.b.graduates>s.a.graduates).length});
   }
 }
 return result;
}
if(import.meta.url===`file://${process.argv[1]}`) console.log(JSON.stringify(experiment(),null,2));
