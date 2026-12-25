# Exact SU(2) heatbath follow-up
Author: Uncle Ted.

Finite pinned V=I Wilson pilot as in ../README.md. To address poor β=2.3 Haar-independence Metropolis behavior, exact single-link conditional draws on unit quaternions q∈S³ with density proportional to exp(κ a·q), where a is normalized staple vector and κ=β||staple||. Compute staple in real quaternion coordinates as h_i=−local_energy(basis_i), verify local_energy(q)=−h·q against random q. For κ<0.5 use Haar rejection acceptance exp(κ(a·q−1)); κ=0 returns Haar directly. For κ>=0.5, x=1−a·q has density exp(−κx) sqrt(x(2−x)), x∈[0,2]. Draw Gamma(shape 3/2, rate κ), reject x>2, otherwise accept sqrt(1−x/2), then sample uniform S² orthogonal direction via projection of isotropic Haar quaternion onto a⊥. This exactly yields the target conditional; sequential heatbath sweeps preserve the finite Gibbs measure. Column 3 in raw CSV is INTERNAL rejection sampler acceptance, not a Metropolis acceptance rate.

Checks: each chain local vs full action delta, derivative vs centered finite difference, pin immutability, staple orientation. Added 24k independent vMF draws for each κ=0,.2,.5,2,12,50 per chain, quaternion unit norm and mean projection compared to positive 100k-bin quadrature; all 24 moment checks pass within 5 empirical i.i.d. standard errors plus 1e-4 tolerance, 576,000 total independent sampler-control draws. Logs retained; controls don't establish Markov chain equilibration.

Run actual on cloud CPU: N=8, T=4, L∈{2,4}, β=2.3, same two hot/cold seeds 31415+100L+hot, 200 burn, 150 retained, thin3. 600 configuration-indexed observable records.
```sh
g++ -O3 -std=c++17 pilot.cpp -o pilot
for L in 2 4; do for H in 0 1; do
  seed=$((31415+100*L+H))
  ./pilot 8 4 $L 2.3 $seed $H 200 150 3 > run-L${L}-B2.3-H${H}.csv 2> run-L${L}-B2.3-H${H}.log
done; done
python summary.py > results.json
```

Hot/cold plaquette averages now agree more closely than prior pilot: L2 .622134/.623128; L4 .603169/.603995. Internal rejection acceptance ~.96. L2 nearest distance2 covariance .0468±.0080 (ten descriptive 30-record time batches); farther intervals all include zero. L4 distance4 −.0066±.0269, distance8 −.0235±.0277, distance12 −.0143±.0703, same-path separated −.0110±.0410. All L4 unresolved. This is a successful finite sampler implementation and improved observable mixing diagnostic, NOT a rigorous chain convergence, exponent or operator norm result. Signed symmetry average can cancel, all coarse holonomies are identity, one generator only, fixed small volume/time. The actual uniform marked conditional bound remains entirely open. Do not use these data as proof or infer mass.
