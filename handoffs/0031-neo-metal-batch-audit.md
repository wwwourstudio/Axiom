# Neo Metal batch audit — December 24, 2026
Author: Uncle Ted.

Actual 8-core Apple M1, native Swift -O, Metal compute. Same fixed 48 earlier native-label train rows, 30 epochs per candidate, different bounded learning-rate/regularization pairs. Three warmed repeats, identical starting weights and row order per candidate. Compare serial and DispatchQueue multicore CPU against GPU command/readback; exclude pipeline compilation, fixed input buffer creation and per-run output allocation/seeding from timed sections equally. Metal output checked against CPU; no checkpoint promoted, no additional agents and no claims about solving more theorems.

1 configurations (10080 head updates): serial 1.140ms, multicore 1.163ms, GPU 5.761ms, speedup GPU/multicore 0.202×, max absolute weight diff 5.364e-7.
16 configurations (161280 head updates): serial 17.835ms, multicore 3.714ms, GPU 6.886ms, speedup GPU/multicore 0.539×, max absolute weight diff 1.192e-6.
64 configurations (645120 head updates): serial 66.161ms, multicore 12.543ms, GPU 6.328ms, speedup GPU/multicore 1.982×, max absolute weight diff 1.192e-6.
128 configurations (1290240 head updates): serial 129.863ms, multicore 27.019ms, GPU 8.603ms, speedup GPU/multicore 3.141×, max absolute weight diff 1.192e-6.

All serial/multicore weights exactly matched; GPU divergence <= 1.193e-6. Measured crossover in tested batches between 16 and 64, not a general GPU benchmark. For Neo use GPU for bounded candidate batches where measured advantage exists, CPU for small sequential work; native Lean CPU verification remains mandatory. Hold out fresh case families and select candidates from train/validation only; never select against archived exam. Next: generate a fresh *training* bank and compare one JEPA teacher with matched simple lesson policy on observed learner transitions. `swift -O -suppress-warnings kits/math-school/neo-metal-batch-audit.swift` reproduces actual measured methodology.
