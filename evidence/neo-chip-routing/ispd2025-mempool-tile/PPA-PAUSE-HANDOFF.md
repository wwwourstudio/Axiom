# Paused research checkpoint: complete native grades

Author: Uncle Ted.

User explicitly paused chip optimization and returned to Yang–Mills. No additional routing candidate search was launched. Both completed independent Linux native PPA runs and the exact Mac routing evidence remain preserved.

| Layout | WNS | TNS | Power (W) | Congestion |
|---|---:|---:|---:|---:|
| Frozen Mac, exact Linux replay | −0.88948005 | −4601.17187500 | 0.149621055 | 3,094,132.6280 |
| Best congestion Mac, exact Linux replay | −0.91966790 | −4633.56689453 | 0.149937436 | 2,708,496.8563 |
| Hippo visible, published | −0.37867799 | −1610.013794 | 0.143104538 | 3,019,425.0695 |
| RL-Route visible, published | −0.48879835 | −2225.456055 | 0.145150483 | 2,478,317.562 |

The congestion repair improved visible raw weighted objective by 0.12057696 before runtime scaling, despite slightly worsening all three PPA metrics. Neither Neo route beat Hippo or RL-Route on timing/power. Champion raw weighted score remains +4.638043344 worse than Hippo, +3.831909300 worse than RL-Route. No overall contest or silicon win.

The already-launched separate critical-path diagnostic finished on the native Tcl engine and emitted 4,556,547 bytes of JSON-like output in the isolated workspace. Strict JSON parser rejected an invalid escape in a net name (line 6, column 35); no target extraction, model training, or new optimization run was undertaken. Preserve this raw diagnostic locally as potential future input only, not parsed evidence.

## Resume pointers

- Reproduce exact Mac layouts: [frozen](README.md), [tournament](REPAIR.md), [A/B](RANKED-AB.md), [notes](TRAINING-NOTES.md).
- Exact PPA inputs: [PPA gate](PPA.md), [Linux preflight](LINUX-PPA-PREFLIGHT.md), [Debian build](LINUX-DEBIAN-BUILD.md), [native timing build](LINUX-NATIVE-TIMING.md), [complete PPA](NATIVE-PPA.md).
- Final local executable SHA-256 `0a05f713abb6a80b8da2efc47cae95ce57e8f99d168646299f5234352b3d00be`; current exact fork source revision `1a29dadda2c06e2cb2f5b09b8f7425778dd88b47`. Pinned OpenSTA and ABC remain unchanged. C++/Tcl algorithm sources are unpatched; build regenerated only the tracked `src/grt/messages.txt` diagnostic metadata file. To rebuild add official spdlog 1.8.1 prefix, ensure newer Debian spdlog/fmt headers cannot shadow it, enable explicit isolated Tcl readline paths, and omit unrelated Python wrappers; see `linux-configure-final.sh`. No system installation or paid resources.
- Frozen route SHA `563135b80d2a763fc46e7cfe81c8abca51e9e5882ecdf44315466e2b199761a8`; congestion winner SHA `a41eb54335d001c034145bab6f12669c78b0ff052e9a6a01118664413bd5824c`.
- Native frozen log SHA `f777c5f73020271574497887b511ac295fa6680415a2631f451c07fe86c5db99`; champion log SHA `3cd92da3b65e6dc98508cb3c0b99bd389914e228baafead0dde6b67dd618866c`.
- Diagnostic raw file SHA `635dc886c439cfa01bf2cf25929fbd6660ef7967a3749ce8132ea51433408524`, kept local, invalid strict JSON noted. No more chip work scheduled.

The actual benchmark binary, original benchmark data, 100k notes and full route layouts are kept in their authorized local/cloud experiment folders. Repository stores small provenance, source, replay instructions and raw grade logs only. 
