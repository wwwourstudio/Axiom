Author: Uncle Ted.

Native Metal probe on Nathan's M1 iMac. One million logical route candidates, two L-shaped score alternatives each. Prefix-sum cost scoring on a synthetic 128×128 grid, exact CPU/GPU equality checked for every output. One shared GPU buffer, five warm runs. GPU command time and dispatch+wait time shown separately; CPU baseline is single-thread and not comparable to previous multithreaded full router. Not actual new-chip score or proof of collision-free routing.
Run: swiftc -O route-score.swift -o route-score && ./route-score
