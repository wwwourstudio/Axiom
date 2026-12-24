# Family-disjoint dependency retrieval on 520 compiled Lean-core declarations
Author: Uncle Ted. December 24, 2026 UTC.
## Actual experiment
This is supervised premise retrieval on existing proof dependency labels extracted from compiled Lean core, not proof generation or a trained JEPA. Corpus pinned Lean 4.37.0-rc2, 520 unique declarations, source blob 883baef4f4bd5970142ab8033c614640095dbcc5. Train 340 declarations (110 eligible queries), dev Sum 60 (15), test Array/Fin 120 (43). Train-family query labels contain no dependencies in held families among sampled records. Train candidate metadata only from train families; dev/test candidate pool contains all 520 public declaration types and names except the query; labels not used as features. No chronological availability guarantee; unobserved dependencies and potential cycles make this an offline retrieval diagnostic, not a proving benchmark. Restricting retrieval candidates to train families would leave only 2 test queries and 0 dev queries, so index metadata is allowed, but test proof labels are never used for training. 
## Method/results
Seven-feature random-initialized pairwise logistic ranker, five seeds, 25 epochs, 40 sampled negative comparisons per positive, fixed step size .04, regularization .0005, trained only on 110 eligible train-family queries. Compare simple lexical and stronger weighted lexical rankers. No outside data or pretrained weights. Tool execution about 1.7s excluding fetch; not production latency. Five candidates, no seed chosen by test score. 
- Strong baseline top1 46.51%, top5 79.07%, MRR 0.6031.
- Learned mean top1 48.37%, top5 76.74%, MRR 0.6013.
- Test 43, only 1 query difference in top1 for four seeds; top5 regressed from 34/43 to 33/43. Not a meaningful improvement.
- Rejected promotion; preserve incumbent. Prior exercise bank retired for broad claims. Next extract more audited dependency-linked declarations with known import order and independent exact-statement proof tasks; evaluate teacher scheduling against fixed baselines only on a new blind set.
- Reproduce `node experiments/core-family-ranker.mjs`. Code commit 12acb90ed6ebd9a58665992d3d2607dc15671cdf. Full run metrics and actual learned parameter vectors below.
```json
{
  "splits": {
    "train": 340,
    "dev": 60,
    "test": 120,
    "trainQueries": 110,
    "devQueries": 15,
    "testQueries": 43
  },
  "baseline": {
    "lexical": {
      "n": 43,
      "top1": 0.46511627906976744,
      "top5": 0.7209302325581395,
      "mrr": 0.5945523049808938
    },
    "stronger": {
      "n": 43,
      "top1": 0.46511627906976744,
      "top5": 0.7906976744186046,
      "mrr": 0.6030794476394022
    }
  },
  "runs": [
    {
      "seed": 17,
      "weights": [
        2.6214877849091764,
        2.920852833960948,
        1.531447219887182,
        0.7715052199360155,
        1.420141844842384,
        1.5781188674382807,
        -1.561035037143661
      ],
      "dev": {
        "n": 15,
        "top1": 0.8666666666666667,
        "top5": 0.8666666666666667,
        "mrr": 0.8690708252111762
      },
      "test": {
        "n": 43,
        "top1": 0.46511627906976744,
        "top5": 0.7674418604651163,
        "mrr": 0.591145687051455
      }
    },
    {
      "seed": 29,
      "weights": [
        2.6925313402293805,
        2.648637196837636,
        1.3966261904660546,
        0.754606800576734,
        1.3660289416908944,
        1.6359981491864803,
        -1.7362887899295725
      ],
      "dev": {
        "n": 15,
        "top1": 0.8666666666666667,
        "top5": 0.8666666666666667,
        "mrr": 0.8690708252111762
      },
      "test": {
        "n": 43,
        "top1": 0.4883720930232558,
        "top5": 0.7674418604651163,
        "mrr": 0.6035626257246655
      }
    },
    {
      "seed": 43,
      "weights": [
        2.6524535449996156,
        2.7135437851307733,
        1.3947223556992108,
        0.6273625700619009,
        1.3190134183884497,
        1.7851591367756916,
        -1.7478614107085921
      ],
      "dev": {
        "n": 15,
        "top1": 0.8666666666666667,
        "top5": 0.8666666666666667,
        "mrr": 0.8690708252111762
      },
      "test": {
        "n": 43,
        "top1": 0.4883720930232558,
        "top5": 0.7674418604651163,
        "mrr": 0.6047254164223399
      }
    },
    {
      "seed": 71,
      "weights": [
        2.6753054276129644,
        2.665403123504171,
        1.4160381500460306,
        0.5926327793430638,
        1.2953149661524903,
        1.675521799909206,
        -1.6815221116136037
      ],
      "dev": {
        "n": 15,
        "top1": 0.8666666666666667,
        "top5": 0.8666666666666667,
        "mrr": 0.8690708252111762
      },
      "test": {
        "n": 43,
        "top1": 0.4883720930232558,
        "top5": 0.7674418604651163,
        "mrr": 0.6031473433326388
      }
    },
    {
      "seed": 103,
      "weights": [
        2.600146794168576,
        2.872167570488327,
        1.4675181843771923,
        0.6676329719200558,
        1.292268225621141,
        1.5951913364016639,
        -1.5820118616454495
      ],
      "dev": {
        "n": 15,
        "top1": 0.8666666666666667,
        "top5": 0.8666666666666667,
        "mrr": 0.8690708252111762
      },
      "test": {
        "n": 43,
        "top1": 0.4883720930232558,
        "top5": 0.7674418604651163,
        "mrr": 0.6037933430130643
      }
    }
  ]
}
```
