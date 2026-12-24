# Axiom physics classroom: observation-only motion pilot
Author: Uncle Ted. December 24 2026 UTC.

**Actual tiny model training on synthetic physics, not a trained JEPA, not actual video or GPU shader and not doctorate graduates.** Separate specialist experiment, never part of Lean-only foundation. Procedural classroom emits eight 192-pixel frames, one marker per frame. Learner sees only pixels; observation report deterministically extracts measured positions, not hidden acceleration. Generator uses 1D constant acceleration with randomized position/velocity; future numeric target known only to training feedback or evaluator. Train 384 episodes, dev 128, test 256; distinct seeds and disjoint absolute acceleration ranges train .001–.004, dev .004–.005, test .005–.007. No outside data. Same-process simulation is interface separation, not a security sandbox or GPU rendering validation. No general physics inference claim.
Twenty-four independent fresh initialization 8→12 tanh→1 predictors, 16 epochs of 384 training episodes per candidate, fixed lr .006. Select by dev MAE only, once, then test. Exact fixed velocity extrapolation from observed endpoints and least-squares quadratic fit using observed pixels are genuine baselines, neither sees hidden parameters. Actual CPU/V8 run ~1.2s for toy benchmark, no hardware/paid APIs. Pixel units normalized to [-1,1].
|Test model|MAE|RMSE|Within 1 pixel|
|---|---:|---:|---:|
|Constant velocity|0.09080|0.09126|0.0%|
|Quadratic fit|0.00822|0.01006|65.6%|
|Selected neural seed 1973|0.04987|0.05115|0.0%|

Candidate reduced MAE ~45% versus velocity but ~6.1× worse MAE than quadratic fit; zero held-out targets within one pixel. **Reject promotion.** Keep selected weights below only as research checkpoint. 12-episode shape, one marker, report no hidden target, deterministic observation checks passed. Next experiment: blind pendulum and acceleration-law identification with independent held-out world families, output structured hypothesis reports; teacher selection compare fixed and adaptive lesson choices using learner gains. Keep same 24 total research slots, no autonomous copying, no claims of real-world physics or doctorate. Reproduce node experiments/blind-physics-classroom.mjs. Commit 22a0cedabf3a60b0329982d6cb3d0904a2041a70.

Actual selected weights and per-seed dev scores:
```json
{
  "train": 384,
  "dev": 128,
  "test": 256,
  "baseline": {
    "constantVelocity": {
      "n": 256,
      "mae": 0.09080351847717243,
      "rmse": 0.09125750525951153,
      "withinPixel": 0
    },
    "quadratic": {
      "n": 256,
      "mae": 0.008217721962905043,
      "rmse": 0.010062133498486085,
      "withinPixel": 0.65625
    }
  },
  "candidate": {
    "seed": 1973,
    "dev": {
      "n": 128,
      "mae": 0.036212206051531685,
      "rmse": 0.0385555970642728,
      "withinPixel": 0
    },
    "test": {
      "n": 256,
      "mae": 0.049872795836411674,
      "rmse": 0.05114917237832338,
      "withinPixel": 0
    },
    "weights": {
      "w": [
        [
          -0.09749358136128204,
          -0.049828505831930596,
          0.05269453394144897,
          0.04303124160154504,
          -0.033194504560554776,
          0.07287297611523604,
          0.056996413043419264,
          -0.05803415789268911
        ],
        [
          -0.06748164927582517,
          0.11760866498984641,
          0.16065464109981797,
          0.1503392079184807,
          0.1658593593563436,
          0.1254944758136881,
          0.036644564607779796,
          -0.07587436116300524
        ],
        [
          0.05380304803916695,
          -0.09166318408619949,
          -0.0741742603386353,
          -0.12790548452386596,
          -0.1666049177459917,
          -0.15917258485212657,
          0.018093276395912294,
          0.04597021997906268
        ],
        [
          -0.013615621168584396,
          0.01733223617365125,
          -0.1052112500043626,
          -0.19367123330560496,
          -0.13615028053354686,
          -0.15710637014282613,
          -0.0075835351691812556,
          -0.08430606327019632
        ],
        [
          0.10229821552091682,
          0.07145859100208511,
          -0.0784060273952746,
          -0.03606460264273325,
          0.04658926419594332,
          0.11279710883364544,
          0.03237013909527509,
          0.028710378566756845
        ],
        [
          0.017064101302258706,
          0.012828652931602942,
          0.0937899861162125,
          0.15271727873660945,
          0.08958545431043713,
          0.029969465257352904,
          -0.000004078800360155515,
          -0.041332001751288774
        ],
        [
          0.04994869209453085,
          -0.14273337584730256,
          -0.06566820701712477,
          -0.06685456200871279,
          -0.0934446661215804,
          -0.03622496022870999,
          -0.11138980673480244,
          0.0609657368157059
        ],
        [
          0.07378539476393484,
          0.012633075104872096,
          0.12223150766476022,
          0.03770773024647373,
          0.09656914059992242,
          -0.024599097744718773,
          -0.016837124873221854,
          0.08876864858902991
        ],
        [
          0.04298486533415337,
          0.047258926855994934,
          -0.1489879961289991,
          -0.11035714370461198,
          -0.0955318189641596,
          -0.017180264931526867,
          0.07362149914308033,
          -0.07847647382877768
        ],
        [
          -0.02381385671717027,
          0.09287843441161509,
          0.02252167569290802,
          0.07594985623056581,
          0.09122051557368811,
          0.038534916546517556,
          0.01791597008605303,
          0.005974525446072221
        ],
        [
          -0.04039571858459617,
          -0.09927879036363205,
          -0.06780283194898759,
          -0.13297831349277695,
          -0.18953259854228816,
          -0.048571862413349265,
          -0.020651607790211992,
          -0.09032120942138136
        ],
        [
          -0.08025196787286051,
          -0.07771372561090677,
          0.055504910159701715,
          0.029228364215886527,
          0.0011957066187282112,
          -0.10528500685018548,
          -0.04927724801180243,
          -0.012977920984849334
        ]
      ],
      "b": [
        -0.00008133362007703864,
        0.002642407919540439,
        -0.0003204328641424014,
        -0.0014107264698565772,
        -0.0006033262112863023,
        -0.0003243159530144722,
        0.00002577176022680304,
        -0.00020920544861897583,
        0.0007254005183554991,
        -0.0012408095177667325,
        -0.003090798313770719,
        0.00043199133160989845
      ],
      "v": [
        -0.026787121532665627,
        -0.31495534231248434,
        0.25824678614143337,
        0.29596155496361,
        -0.05760690081248674,
        -0.1871965130696849,
        0.2079982669733952,
        -0.14349837313354466,
        0.14389120782223708,
        -0.1043890299816203,
        0.29678913856871114,
        0.058049372667331546
      ],
      "c": 0.005117584367507372
    }
  },
  "devCandidates": [
    {
      "seed": 1973,
      "dev": {
        "n": 128,
        "mae": 0.036212206051531685,
        "rmse": 0.0385555970642728,
        "withinPixel": 0
      }
    },
    {
      "seed": 1905,
      "dev": {
        "n": 128,
        "mae": 0.03771081516838602,
        "rmse": 0.04016022657166268,
        "withinPixel": 0
      }
    },
    {
      "seed": 1769,
      "dev": {
        "n": 128,
        "mae": 0.038381154481628404,
        "rmse": 0.040658116893534074,
        "withinPixel": 0
      }
    },
    {
      "seed": 1752,
      "dev": {
        "n": 128,
        "mae": 0.03848134872428143,
        "rmse": 0.040845668332465244,
        "withinPixel": 0
      }
    },
    {
      "seed": 1939,
      "dev": {
        "n": 128,
        "mae": 0.03853997683042439,
        "rmse": 0.04093086028673574,
        "withinPixel": 0
      }
    },
    {
      "seed": 1820,
      "dev": {
        "n": 128,
        "mae": 0.0390024951569088,
        "rmse": 0.041314270645937054,
        "withinPixel": 0
      }
    },
    {
      "seed": 1888,
      "dev": {
        "n": 128,
        "mae": 0.03937567133205121,
        "rmse": 0.041714854442812234,
        "withinPixel": 0
      }
    },
    {
      "seed": 1735,
      "dev": {
        "n": 128,
        "mae": 0.039414306846720384,
        "rmse": 0.04177490382690518,
        "withinPixel": 0
      }
    },
    {
      "seed": 2058,
      "dev": {
        "n": 128,
        "mae": 0.039440666064821925,
        "rmse": 0.04199480073244424,
        "withinPixel": 0
      }
    },
    {
      "seed": 1922,
      "dev": {
        "n": 128,
        "mae": 0.03973135494810061,
        "rmse": 0.042150570021000644,
        "withinPixel": 0
      }
    },
    {
      "seed": 1786,
      "dev": {
        "n": 128,
        "mae": 0.039921031118780086,
        "rmse": 0.04233752658159139,
        "withinPixel": 0
      }
    },
    {
      "seed": 1718,
      "dev": {
        "n": 128,
        "mae": 0.04019343324199753,
        "rmse": 0.042444903788001614,
        "withinPixel": 0
      }
    },
    {
      "seed": 1854,
      "dev": {
        "n": 128,
        "mae": 0.040247879647285024,
        "rmse": 0.042673087183542444,
        "withinPixel": 0
      }
    },
    {
      "seed": 1837,
      "dev": {
        "n": 128,
        "mae": 0.0402716304590737,
        "rmse": 0.04269489078506066,
        "withinPixel": 0
      }
    },
    {
      "seed": 2007,
      "dev": {
        "n": 128,
        "mae": 0.04045150931003899,
        "rmse": 0.04283517832820799,
        "withinPixel": 0
      }
    },
    {
      "seed": 2041,
      "dev": {
        "n": 128,
        "mae": 0.0404956424185945,
        "rmse": 0.0429790951929484,
        "withinPixel": 0
      }
    },
    {
      "seed": 1871,
      "dev": {
        "n": 128,
        "mae": 0.04084503068854272,
        "rmse": 0.043180597958711237,
        "withinPixel": 0
      }
    },
    {
      "seed": 2075,
      "dev": {
        "n": 128,
        "mae": 0.04089550306264861,
        "rmse": 0.04332027245761094,
        "withinPixel": 0
      }
    },
    {
      "seed": 2024,
      "dev": {
        "n": 128,
        "mae": 0.04102011509795217,
        "rmse": 0.043482999314624494,
        "withinPixel": 0
      }
    },
    {
      "seed": 1803,
      "dev": {
        "n": 128,
        "mae": 0.041409102398945886,
        "rmse": 0.043794583885219694,
        "withinPixel": 0
      }
    },
    {
      "seed": 1990,
      "dev": {
        "n": 128,
        "mae": 0.04142487024806274,
        "rmse": 0.04391808646883021,
        "withinPixel": 0
      }
    },
    {
      "seed": 1956,
      "dev": {
        "n": 128,
        "mae": 0.04156791473310759,
        "rmse": 0.04392697947322076,
        "withinPixel": 0
      }
    },
    {
      "seed": 2092,
      "dev": {
        "n": 128,
        "mae": 0.04177096069023254,
        "rmse": 0.044165858853318085,
        "withinPixel": 0
      }
    },
    {
      "seed": 1701,
      "dev": {
        "n": 128,
        "mae": 0.04303681135912678,
        "rmse": 0.045494806625939826,
        "withinPixel": 0
      }
    }
  ],
  "exampleObservation": {
    "observed": [
      0.2774869109947644,
      0.287958115183246,
      0.30890052356020936,
      0.32984293193717273,
      0.3507853403141361,
      0.38219895287958106,
      0.4136125654450262,
      0.45549738219895297
    ],
    "firstStep": 0.010471204188481575,
    "lastStep": 0.041884816753926746,
    "description": "Observed marker at 0.277 initially and 0.455 after seven intervals; final displacement per interval 0.042. The acceleration hypothesis requires testing."
  }
}
```
