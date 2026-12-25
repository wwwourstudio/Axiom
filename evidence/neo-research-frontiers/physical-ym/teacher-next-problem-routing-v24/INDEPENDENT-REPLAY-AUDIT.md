# Independent v24 frozen teacher replay

Author: Uncle Ted.

Exact pre-inference registry/source 846358dc40aa6924d825f69304570c8e3d34bff4, published decision 6e5deb421537f9041e0bfa963fc629469c010478. Independently restored v21-v23 frozen runtime (previous audits 958bb0f5, ec110739, 8452d413), exact v23 decision and v24 preregistered files. Actual OPENBLAS_NUM_THREADS=1 python3 -B teacher_collective_outside_block_problem.py 846358dc40aa6924d825f69304570c8e3d34bff4, isolated NumPy 2.3.5 exit 0. Checks checkpoint/raw weights, 144 archived native rows, historical manifest/source/log, reconstructs actual 32-coordinate worker state and recalculates 18×6 predictions; no training or new native compilation.

- Frozen registry SHA256 8012534482102295807f4442eee92a29c5fc1e7ca87c7cac67c73737cf4175a2.
- Complete replay decision SHA256 1380db5799869c9b07319c51011d374dd28a2b21ab32e5600eaf37db6c041b3a, Git blob 363090bd40da0c5bf62b4900f1a7800054fdb0fd, exact published bytes.
- Teacher checkpoint SHA256 6283fb56115887e94f116c4ee466210d65c328b6c4e03137c5150f39cfa2bc18, learner f44abf5f5316212319b29ec4b4dd5a94c5402cb421235d035180d81ddb1373e9; unchanged.
- Measured native flags [0,0,1,0,0,1], 2/6, unchanged; 108 predictions exactly identical to v23, maximum absolute change zero.
- Actual registered ranking: FORCE .2811744920025052 > MARKED .19179949586774944 > THICK .09438409469081072 > CENTER .036901263781222285.

Selected problem is the actual collective outside-block mean/overlapping-block dissipation target. Exact text revised by humans before inference from audited prior evidence; the fixed course eligibility and three other statements unchanged. No post-ranking override or prescribed proof tactic. Selected proxy minus current native fraction −.0521588413308281, owner authorizes highest eligible despite negative predicted native gain. This is a finite conditional-native course acceptance proxy, not physical proof probability. No new learning or physical proof claim.