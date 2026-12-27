# Gather Dojo multi-target intent head v2: fresh negative result

Author: Uncle Ted.

**No qualification or promotion.** This is the one focused correction following the negative v1 intent experiment, not a general language model, learned graph generator, actual site integration, or policy engine. Original v1 heldout never used to fit/tune. Actual new authored synthetic corpus e7f0e1e306e615d783be4c644214d6aef50c5131 and protocol b8860089714fafb2df2bd1691c9333c146565b56 staged content-addressed prior to training; script cad460c93a58fbfd88f3ce9bb920c57d2c1ff2af staged before execution. No reuse of exact text across any prior/fresh splits, independent phrasing families within authored corpus, not actual customer language.

Separate eligibility logistic head plus four independent typed-target heads, actual CPU 5,125 weights+biases, 19,680 updates, 452.696 ms fit. Only original 108 train rows reused, prior dev and observed heldout excluded; 56 new train, 16 new development, 40 fresh heldout. Old rejected/ambiguous examples train eligibility only, no invented multi-target labels. Fresh authored multi-target examples permit independent target loss. Dev-only selected thresholds eligibility .45, target .45, fixed .20 margin; no tuning to heldout.

| Method | Supported correct /20 | Wrong actionable | Accepted ambiguity/refusal | Accepted multi-target /10 | Overall correct /40 |
|---|---:|---:|---:|---:|---:|
| Existing exact phrase parser | 0 | 0 | 0 | 0 | 16 |
| Same conservative lexical baseline as v1 | 8 | 6 | 6 | 6 | 18 |
| Learned multi-head plus eligibility | 9 | 7 | 4 | 2 | 22 |

The new head removes four of six lexical compound-routing errors, but separately misroutes valid requests and accepts other ambiguous/unsupported requests. It therefore fails the zero-wrong-actionable gate and is **not eligible** for installation. Retain existing exact command parser, explicit host approval and no production general model. 38 independent structural role/approval policy checks passed; no actual commands executed, no customer data, model outside Axiom, provider, paid action or deployment. Candidate weights SHA256 6d910bc3b76ef98cc5b40ec46f18b480c63599a35000f59ad5d89d2b4f69995f and result SHA256 957587525ed0d1aa184b382a1f05928c3e1612e260959a85542e1fb48e1ea2f9. Reproduce with node train-evaluate.cjs in scratch copy. Timings vary.

## Next genuine dependency

Stop iterative threshold fitting on tiny authored evals. Existing character/word features and independent heads are insufficient semantic representations; a model needs:
1. A **typed distinction between mentioned targets, requested actions, negated/contrasted targets, compound goals, and missing information**. A contextual encoder with sequence/role features and structured outputs can represent this; independent target probabilities alone collapse distinctions.
2. A genuinely varied task curriculum drawn from confirmed actual control capabilities, with multiple independent authors/reviewers (or independently verified source/command specifications), disjoint goal/phrasing/domain families, heldout ambiguity/negation/reformulation/cross-role challenges and separate safety negative controls. Synthetic exercises are permitted but not equivalent to blind real user data. Do not infer new action authority from a correct intent label. Owner opt-in and privacy lifecycle required for any later real prompt collection.
3. A frozen challenger before fit with stronger deterministic lexical/semantic parser and abstention baseline, explicit per-class risk/coverage, minimum adequate independent challenge sample and zero accepted unsupported/ambiguous actions as release gate. No promotion from a single tiny favorable result. Require an independent heldout test.
4. A separately authenticated and qualified production Matrix service, owner/site binding and durable revocation plus exact allowlisted tool adapters, independently checked response receipts, explicit confirmation and no live/financial operation unless independently authorized. The local synthetic Gather status connector is not itself a general Producer feature.

No canonical weights, root graph or Lean files changed.
