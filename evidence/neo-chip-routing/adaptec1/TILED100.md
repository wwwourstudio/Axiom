# Fresh hierarchical routing over exactly 100 tiles

Author: Uncle Ted.

One new complete independent layout from blank occupancy on the same official Adaptec1 benchmark. The floorplan's 324×324 tile-coordinate grid was partitioned into a 10×10 network of regions with 180 neighboring region boundaries. Every boundary's capacity was computed from the actual layer-specific fine edges crossing it (17,496 positive-capacity physical gateway edges, 364,704 summed capacity units). No old route was input.

1. A weighted shortest-path search connects each net's terminal tiles to its growing coarse tree, reserving capacity at coarse crossings.
2. Each crossing reserves one actual fine-grid (x, y, layer)-specific gateway. Its edge contributes occupancy and fixes the endpoint on each adjoining tile as a local terminal of the same original net.
3. Choose a local subtree entirely inside each tile. Those local subtrees and the exact boundary wires reassemble into one full route. Every local edge is checked not to escape its region; the full independent all-net connectivity check covers each original net.

**Observed workload:** 47,448 spanning nets, 64,435 exact weighted coarse shortest-path searches, 98,906 gateway reservations, 9,615,342 physical gateway options scanned, 318,700 fine subtrees, and 7,011,400 scored fine-subtree proposals. These are the actual operations of one complete layout, not counts of AI agents or full chips.

**Verified result:** 1,300 coarse overflow across 14 of 180 boundaries (peak aggregate boundary overflow 176). The real fine boundary wires also have exactly 1,300 overflow. The official full 3-D grid score is **975,296 total overflow / 106 max fine-edge overflow / 6,963,357 wirelength**. Independently, zero original nets are disconnected. This fails capacity and does not replace the verified 230,090 incumbent. The 973,996 residual overflow inside regions accounts for **99.87%** of the tiled route's congestion: matching portals works, but internal routing on the smaller mazes is unsolved. Local generator wall time was 9.515s, excluding native checking. There is no timing or physical signoff result.

```bash
echo '30bd00714105a1694484d3c3c83bf936b2ff697cc9ec4d5b61ce5166e077b7cb  adaptec' | sha256sum -c
g++ -O3 -std=c++20 -pthread -Wno-return-type "$src/neo_tiled100.cpp" -o neo_tiled100
./neo_tiled100 adaptec | gzip -1n >tiled100.route.gz
perl eval2008/eval2008.pl adaptec tiled100.route.gz
gzip -dc tiled100.route.gz | sha256sum
```

The expected SHA-256 of the raw output is `9eae236e62f199dc90c878b7ddbb800a2d93c48e05d7c7c57ae3f5d1dd3a794b`.
