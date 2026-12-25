# Finite conditional SU(2) pilot (empirical, not proof)
Author: Uncle Ted.

The attached pilot.cpp implements normalized Haar quaternion SU(2) links on a periodic 4D lattice, spatial 8³ and temporal 4, exact time-zero straight coarse paths of length L=2 or 4. All selected coarse holonomies V_i=I, so in partial-tree gauge every selected fine path link is pinned identity, all other fine links remain variables. Target exp(β∑plaquette scalar quaternion part) product Haar. Haar-independence single-free-link proposal is symmetric/reversible; exact Metropolis acceptance is min(1,exp(−βΔS0)), where S0=−∑plaquette real parts. Sequential sweep compositions preserve the target. β=0 yields independent free Haar links after one full sweep, acceptance exactly 1. This is a finite exploratory sampler, not guaranteed equilibration at positive β.

Actual run on Dot cloud single CPU, no Mac load: twelve chains, combinations L=2 or4, β=0,1.2,2.3, one hot and one cold initialization per combination. Seeds 31415+100L+hot, 120 burn sweeps, 100 retained observable records, 3 sweeps between records. 1,200 records (not full saved gauge-field snapshots). Each chain checked a free-link local action difference against full action, pinned-link normalized local score against centered finite difference, and immutability of all pinned links at every record. All controls passed; 192 or24 selected paths for L2/L4. Raw CSV rows: sample, plaquette average, cumulative acceptance, mean midpoint score, mean spread score, then per stratum "distance:pair_count:mean_cross_product:mean_left_score:mean_right_score"; same-path separated positions similarly tagged "same". Same-orientation distinct path pairs have disjoint plaquette stars; sufficiently far bins at β0 have disjoint free-link supports and hence zero covariance exactly; near disjoint stars alone need not imply disjoint underlying free-link supports. Scores use one fixed unit generator, not maximum over generators or all coordinate covariance.

Reproduce:
```sh
g++ -O3 -std=c++17 pilot.cpp -o pilot
for L in 2 4; do for B in 0 1.2 2.3; do for H in 0 1; do
  seed=$((31415+100*L+H))
  ./pilot 8 4 $L $B $seed $H 120 100 3 > run-L${L}-B${B}-H${H}.csv
done; done; done
python summary.py > results.json
```

No pair-count inflation: ten time batches (5×20 retained samples per chain) estimate descriptive covariance uncertainty, centered using pooled means. Reported t9 halfwidth is an exploratory batch spread, not a guaranteed confidence interval under residual autocorrelation or hot/cold disagreement. Raw paired strata average symmetry-equivalent geometry only; different pairs within stratum can still differ, and signed averages can cancel. They cannot establish worst-case absolute covariance or operator norm.

Observed:
- β=0: all reported covariance estimates' descriptive intervals include zero; plaquette averages near 0 and acceptance exactly 1.
- L2 β=1.2: distance2 covariance .0136±.0093, farther strata intervals include 0; hot/cold plaquette .29172/.29204, acceptance .327/.338.
- L2 β=2.3: distance2 .0621±.0212, distance4 .0241±.0133, farther noisy; hot/cold plaquette .62361/.60888, poor acceptance .074/.091. This chain-mixing discrepancy rejects use of these values as decay evidence.
- L4 β=1.2: all spatial/same-path strata broad intervals include zero; β=2.3 similarly poor mixing and broad uncertainty (farthest stratum particularly noisy).

No comparison of exponents, physical scale limit, worst-case V, time-extent limit or stationarity is made. Next stronger empirical test: efficient exact SU(2) heatbath plus overrelaxation or well-mixed symmetric local-angle proposal; longer independently seeded chains with explicit autocorrelation/ESS, bidirectional exact small-lattice checks, varying N,T at fixed L and several L, larger β, arbitrary pinned coarse assignments including large-field adversarial data, all unit-generator covariance blocks and operator norm with uncertainty, same-pair relocation covariance consistency, and maximum/absolute rather than signed symmetry average. This is exploratory training evidence only, separate from Lean and from proof of M.
