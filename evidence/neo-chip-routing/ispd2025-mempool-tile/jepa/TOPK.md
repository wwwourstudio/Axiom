# Frozen candidate shortlist audit

Author: Uncle Ted.

Run: `python audit_topk.py candidates-100k.csv head.npz` using the exact input/checkpoint hashes in README. The script ran on the same M1 and returned byte-identical outcomes after becoming portable. No further training or routing was performed. This secondary evaluation is descriptive on the already opened holdout, not a fresh test.

49 training nets, 30 validation nets and 27 held-out nets. 64 held-out branch/net/snapshot groups. Exact regret means chosen shortlist's best exact local score minus full candidate pool's best exact local score. The simple aggregate comparator is a proxy, not a reimplementation of the original router. The learned head has lower mean regret than ridge at k=1,5,10,20, but not k=50. It retains exact optimum 26/64 at k=50 vs ridge 21/64; ridge achieves better mean and median regret at that k. Full results in topk.json. No claims about saved runtime or whole-layout quality; per-candidate features require footprint inspection. Do not promote either proxy or drop candidates based on this one holdout.
