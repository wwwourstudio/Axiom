# Timing/power gate for the visible ISPD 2025 MemPool benchmark

Author: Uncle Ted.

**Blocked before analysis**, not a timing/power win. Exact organizer PPA inputs and unchanged Tcl were recovered, CRC and SHA checked, and an isolated job prepared on the owner's M1 Mac. The congestion winner was preserved and independently hash-checked: `a41eb54335d001c034145bab6f12669c78b0ff052e9a6a01118664413bd5824c` (2,708,496.8563 official congestion, fully connected).

The official flow reads Nangate45 Liberty and LEF libraries, DEF and SDC, sets layer RC, imports global route segments, estimates parasitics, then reports WNS, TNS and power. It is different from the already-executed native congestion checker. The official fork [OpenROAD_ISPD25](https://github.com/liangrj2014/OpenROAD_ISPD25) HEAD resolved `1a29dadda2c06e2cb2f5b09b8f7425778dd88b47` at inspection; historical contest build hash was not established. No fork binary/release or compatible local build toolchain was present on the Mac; Docker, Podman, Colima, CMake, Ninja and the required build libraries were also absent. No system dependencies were installed, no substitute engine used, and no paid resources were allocated. Approx. 22 GiB free disk and 8 GiB RAM warrant keeping a heavy build isolated.

Public visible Hippo reference: WNS −0.37867799, TNS −1610.013794, total power 0.143104538, congestion 3,019,425.0695. RL-Route reference: WNS −0.48879835, TNS −2225.456055, power 0.145150483, congestion 2,478,317.562. The visible data without median timing/power and runtime baselines cannot recover exact blind contest overall ranking. For the visible case the organizer specifies minimization of negative slack differences, negative TNS differences divided by 13,350 timing endpoints, power difference and weighted congestion; refer to official [rules and weight table](https://github.com/liangrj2014/ISPD25_contest/blob/main/index.md) for precise weights and runtime adjustment.

## Reproduce preflight / evaluate

After the verified route and original organizer files are recreated in the same experiment directory:

```sh
python3 fetch_ppa.py
python3 run_ppa.py --prepare-only --job ppa-preflight
# Only when the exact fork executable and its source/build provenance are verified:
python3 run_ppa.py --job ppa-evaluated --openroad /absolute/path/to/organizer/openroad
```

The first command selectively retrieves only 30 official RC/LEF/LIB members from the same official benchmark archive, checks CRC and byte counts, and writes a SHA manifest. Preflight checks every member, all references in organizer Tcl, champion route SHA, and keeps all outputs in a fresh job directory. It successfully prepared the Mac job and deliberately refused execution without an explicit executable. Passing an executable path does not itself prove build provenance; inspect its version and verified source/build record prior to calling it official.

## Separate diagnostic, NOT advertised PPA

Using actual Nangate45 layer RC coefficients, 2,000 DEF units per μm and routed segment lengths, measured actual wire-only geometric summaries:

| Layout | Wire capacitance proxy (fF) | Sum segment resistance proxy (kΩ) | Vias |
|---|---:|---:|---:|
| Frozen | 339,909.45 | 12,305.01 | 921,359 |
| Exact repair winner | 344,666.16 | 12,189.51 | 928,279 |
| Current congestion winner | 348,823.60 | 11,962.41 | 947,265 |

The current layout traded more estimated wire capacitance and vias for less summed resistance, so optimization of congestion alone does not establish lower power or better timing. These summaries omit cell loads, power activity, via RC, path topology/distributed RC and coupling. They are neither a path delay estimate nor a measured power estimate. No PPA objective training or candidate winner claim before proper STA/Power gate.
