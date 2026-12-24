# Axiom training handoff 0003 — curriculum sensitivity simulation

Author: Uncle Ted.

## Abstract
A seeded Monte Carlo toy model compared eight curriculum policies under four hypothetical learning regimes. This is synthetic sensitivity analysis, not measured JEPA training or Lean proof success. A single trainer remains the design; no multi-trainer model.

## Methods
3,000 learners, eight skills, 180 attempts per policy; 4,320,000 simulated attempts. Shared seeds, starting skill, learning rates and random draws within each learner; different exercise selection changes outcomes. Five exercise difficulties. Modeled forgetting, transfer, noisy feedback, and stable learning. Outcome is **expected** success on a fixed distribution of new simulated difficulties, not observed real-world accuracy. The assumed learning function favors exercises near the learner's frontier; results depend on those assumptions.

## Results
- adaptive-frontier: 57.656% modeled expected accuracy; 28.2% individual wins.
- spaced-frontier: 57.483% modeled expected accuracy; 23.9% individual wins.
- mixed-frontier-replay: 57.119% modeled expected accuracy; 13.6% individual wins.
- weakest: 57.030% modeled expected accuracy; 32.2% individual wins.
- frontier: 55.373% modeled expected accuracy; 2.0% individual wins.
- uniform: 50.293% modeled expected accuracy; 0.0% individual wins.
- hard-first: 36.317% modeled expected accuracy; 0.0% individual wins.
- easy-first: 34.515% modeled expected accuracy; 0.0% individual wins.

Adaptive frontier leads on average by 7.36 percentage points versus uniform; weakest-first leads in transfer and stable regimes, and has the most individual wins. No universal winning policy established. Keep spaced frontier and weakest-first as strong competing baselines.

## Next session
Hold corpus and learner fixed. Establish pinned Lean/Mathlib verified transitions and a family-separated held-out task set; test these three policies at equal attempts and elapsed compute; train one JEPA teacher on training transitions only. Independent Lean kernel/axiom audit required. Do not promote a candidate based on toy metrics. No paid compute or automatic deployment.

## Raw results
```json
{
  "learners": 3000,
  "steps": 180,
  "policies": 8,
  "attempts": 4320000,
  "regimes": {
    "forgetting": {
      "uniform": {
        "heldoutExpectedAccuracy": 0.39007469624630253,
        "winRate": 0
      },
      "weakest": {
        "heldoutExpectedAccuracy": 0.4559748161422922,
        "winRate": 0.15466666666666667
      },
      "easy-first": {
        "heldoutExpectedAccuracy": 0.2538162663360745,
        "winRate": 0
      },
      "hard-first": {
        "heldoutExpectedAccuracy": 0.2581428552508269,
        "winRate": 0
      },
      "frontier": {
        "heldoutExpectedAccuracy": 0.4428100889969077,
        "winRate": 0.013333333333333334
      },
      "spaced-frontier": {
        "heldoutExpectedAccuracy": 0.46991151216255345,
        "winRate": 0.308
      },
      "mixed-frontier-replay": {
        "heldoutExpectedAccuracy": 0.46495443272878517,
        "winRate": 0.172
      },
      "adaptive-frontier": {
        "heldoutExpectedAccuracy": 0.4709059535591489,
        "winRate": 0.352
      }
    },
    "transfer": {
      "uniform": {
        "heldoutExpectedAccuracy": 0.5403425657307517,
        "winRate": 0
      },
      "weakest": {
        "heldoutExpectedAccuracy": 0.6189658748744087,
        "winRate": 0.42933333333333334
      },
      "easy-first": {
        "heldoutExpectedAccuracy": 0.35775518784562005,
        "winRate": 0
      },
      "hard-first": {
        "heldoutExpectedAccuracy": 0.3805492032941898,
        "winRate": 0
      },
      "frontier": {
        "heldoutExpectedAccuracy": 0.5993999109858168,
        "winRate": 0.024
      },
      "spaced-frontier": {
        "heldoutExpectedAccuracy": 0.616352272153171,
        "winRate": 0.19866666666666666
      },
      "mixed-frontier-replay": {
        "heldoutExpectedAccuracy": 0.6130325139527248,
        "winRate": 0.11466666666666667
      },
      "adaptive-frontier": {
        "heldoutExpectedAccuracy": 0.6180045832904786,
        "winRate": 0.23333333333333334
      }
    },
    "noisy": {
      "uniform": {
        "heldoutExpectedAccuracy": 0.5055385720281234,
        "winRate": 0
      },
      "weakest": {
        "heldoutExpectedAccuracy": 0.5547155802135532,
        "winRate": 0.27466666666666667
      },
      "easy-first": {
        "heldoutExpectedAccuracy": 0.38447238061058175,
        "winRate": 0
      },
      "hard-first": {
        "heldoutExpectedAccuracy": 0.3779933817801259,
        "winRate": 0
      },
      "frontier": {
        "heldoutExpectedAccuracy": 0.5381130517372825,
        "winRate": 0.008
      },
      "spaced-frontier": {
        "heldoutExpectedAccuracy": 0.5652871590162678,
        "winRate": 0.26
      },
      "mixed-frontier-replay": {
        "heldoutExpectedAccuracy": 0.5607393995594073,
        "winRate": 0.144
      },
      "adaptive-frontier": {
        "heldoutExpectedAccuracy": 0.5671945324191491,
        "winRate": 0.31333333333333335
      }
    },
    "stable": {
      "uniform": {
        "heldoutExpectedAccuracy": 0.5757791262441073,
        "winRate": 0
      },
      "weakest": {
        "heldoutExpectedAccuracy": 0.651531063669723,
        "winRate": 0.42933333333333334
      },
      "easy-first": {
        "heldoutExpectedAccuracy": 0.3845759225470484,
        "winRate": 0
      },
      "hard-first": {
        "heldoutExpectedAccuracy": 0.4359822096033429,
        "winRate": 0
      },
      "frontier": {
        "heldoutExpectedAccuracy": 0.6346118051163308,
        "winRate": 0.034666666666666665
      },
      "spaced-frontier": {
        "heldoutExpectedAccuracy": 0.6477789876392626,
        "winRate": 0.19066666666666668
      },
      "mixed-frontier-replay": {
        "heldoutExpectedAccuracy": 0.6460228614543647,
        "winRate": 0.11466666666666667
      },
      "adaptive-frontier": {
        "heldoutExpectedAccuracy": 0.650125201581168,
        "winRate": 0.23066666666666666
      }
    }
  },
  "overall": {
    "uniform": {
      "mean": 0.5029337400623213,
      "sd": 0.08270865802862239,
      "winRate": 0
    },
    "weakest": {
      "mean": 0.5702968337249942,
      "sd": 0.09039762364863799,
      "winRate": 0.322
    },
    "easy-first": {
      "mean": 0.34515493933483116,
      "sd": 0.06967293958106456,
      "winRate": 0
    },
    "hard-first": {
      "mean": 0.3631669124821214,
      "sd": 0.08123387913679848,
      "winRate": 0
    },
    "frontier": {
      "mean": 0.5537337142090845,
      "sd": 0.08603702576167102,
      "winRate": 0.02
    },
    "spaced-frontier": {
      "mean": 0.5748324827428137,
      "sd": 0.07953339613507389,
      "winRate": 0.23933333333333334
    },
    "mixed-frontier-replay": {
      "mean": 0.5711873019238205,
      "sd": 0.08089073305050935,
      "winRate": 0.13633333333333333
    },
    "adaptive-frontier": {
      "mean": 0.5765575677124861,
      "sd": 0.08011740910556421,
      "winRate": 0.2823333333333333
    }
  }
}
```

## Reproduction (Node.js, no dependencies)
```js
function simulate(N=3000,T=180){
const policies=["uniform","weakest","easy-first","hard-first","frontier","spaced-frontier","mixed-frontier-replay","adaptive-frontier"];
const regimes=["forgetting","transfer","noisy","stable"];
function rand(seed){let s=seed>>>0;return()=>{s=(Math.imul(1664525,s)+1013904223)>>>0;return s/4294967296}}
const sigmoid=x=>1/(1+Math.exp(-x));let tall={};
for(const rg of regimes)tall[rg]=Object.fromEntries(policies.map(p=>[p,{sum:0,sq:0,win:0}]));
for(let i=0;i<N;i++){let r=rand(2741+i*117),rg=regimes[i%4],D=8,base=Array.from({length:D},()=>0.1+0.55*r()),rates=Array.from({length:D},()=>0.025+0.065*r()),f=(rg==="forgetting"?.004:rg==="stable"?.0003:.0015)*(0.5+r()),tr=rg==="transfer"?.24:.04,noise=rg==="noisy"?.28:.05,draw=Array.from({length:T},()=>[r(),r(),r()]);let scores=[];
for(const p of policies){let m=base.slice(),est=base.map(x=>.5+(x-.5)*.5),last=Array(D).fill(-20),n=Array(D).fill(0);
for(let t=0;t<T;t++){let [u,v,w]=draw[t];for(let j=0;j<D;j++)m[j]=Math.max(0,m[j]-f*m[j]);let d=Math.floor(u*D),level=Math.floor(v*5)/4;
if(p!=="uniform"){let best=-Infinity;for(let j=0;j<D;j++)for(let k=0;k<5;k++){let z=k/4,prob=sigmoid(7*(est[j]-z)),weak=1-est[j],age=Math.min(1,(t-last[j])/40),front=1-Math.abs(prob-.65)/.65,score=0;
switch(p){case "weakest":score=weak+.2*front;break;case "easy-first":score=prob+.08*weak;break;case "hard-first":score=z+.1*weak;break;case "frontier":score=front+.16*weak;break;case "spaced-frontier":score=front+.27*age+.14*weak;break;case "mixed-frontier-replay":score=front+.18*weak+(t%5===0?.95*age:.06*age);break;case "adaptive-frontier":score=front+.25*weak+.19*age+.13/Math.sqrt(1+n[j]);break;}score+=.00001*((j+k+t)%7);if(score>best){best=score;d=j;level=z}}}
let prob=sigmoid(7*(m[d]-level));let success=w<prob*(1-noise)+noise*.5;let learn=rates[d]*(.25+.75*4*prob*(1-prob))*(success?1:.55);m[d]+=learn*(1-m[d]);m[(d+1)%D]+=tr*learn*(1-m[(d+1)%D]);est[d]=Math.max(0, Math.min(1,est[d]+.045*((success?1:0)-sigmoid(7*(est[d]-level)))+.35*learn*(1-est[d])));last[d]=t;n[d]++}
let score=m.reduce((s,x)=>s+[.15,.35,.55,.75,.95].reduce((a,z)=>a+sigmoid(7*(x-z)),0)/5,0)/D;scores.push(score);let a=tall[rg][p];a.sum+=score;a.sq+=score*score;}
let mx=Math.max(...scores);scores.forEach((s,j)=>{if(s===mx)tall[rg][policies[j]].win++})}
const output={learners:N,steps:T,policies:policies.length,attempts:N*T*policies.length,regimes:{},overall:{}};
for(const rg of regimes){let count=N/4;output.regimes[rg]=Object.fromEntries(policies.map(p=>[p,{heldoutExpectedAccuracy:tall[rg][p].sum/count,winRate:tall[rg][p].win/count}]))}
for(const p of policies){let sum=regimes.reduce((a,rg)=>a+tall[rg][p].sum,0),sq=regimes.reduce((a,rg)=>a+tall[rg][p].sq,0);output.overall[p]={mean:sum/N,sd:Math.sqrt(sq/N-(sum/N)**2),winRate:regimes.reduce((a,rg)=>a+tall[rg][p].win,0)/N}}return output} 
console.log(JSON.stringify(simulate(),null,2));
```
