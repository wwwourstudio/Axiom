# Exact Mac-route Linux evaluator preflight

Author: Uncle Ted.

The separate Linux grader has independently recreated the entire Mac routing pipeline without transferring the raw route. Frozen, exact repair and current champion route SHA-256 match Mac byte-for-byte:

- Frozen `563135b80d2a763fc46e7cfe81c8abca51e9e5882ecdf44315466e2b199761a8`
- Exact repair winner `95a78f7f6701500c21987545d26fa374603481c9b19be5ebef4bd500523c380a`
- Champion `a41eb54335d001c034145bab6f12669c78b0ff052e9a6a01118664413bd5824c`

The deterministic A1 branch never references the learned model for prioritization; for this byte-identity repair only, a dummy loadable head file was provided to the parser. No learned predictions were used. The exact route SHA match is the gate. Native Mac routing time remains Mac time, not Linux speed.

Linux PPA input manifest matches Mac SHA `3f1602ebd6510a2fa6e879d9325870e45c034e0e6cd6c381e79645ec413b8c71`; unchanged official Tcl and all 30 member SHA checks passed. No STA/power output yet.

Pinned public sources acquired and verified:
- Contest [fork](https://github.com/liangrj2014/OpenROAD_ISPD25) HEAD `1a29dadda2c06e2cb2f5b09b8f7425778dd88b47`.
- OpenSTA `aa598a2f14c5c142e90391a69988523505e7db3d`.
- ABC `ef5389d31526003c2ebd7e6d6d6fe3848a20f0a2`.
- [OR-Tools 9.11.4210](https://github.com/google/or-tools/releases/tag/v9.11) official Ubuntu22.04 amd64 C++ archive, SHA `f613574d4eae01afd966c8bde199990cbd9fad46035e675d71f17f5c7477eed4`. Direct shared library dependency resolution succeeded.

## Build gate

Linux cloud Debian13 is not the competition machine. No root access or default CMake, Ninja and dependencies were present. Scoped Micromamba 2.10.0 was acquired; build-dependency installation is bounded. CUDD 3.0.0 source and organizer-pinned CMake 3.24.2 attempt are underway; no dependency install outside the experimental environment. Two-thread build, no system changes, and no paid compute. Script `linux-build-and-grade.sh` is staged, not build-certified; place in `ppa-build/` along with the exact source, isolated dependency environment, OR-Tools and CUDD, then run it from that directory. It insists on the exact source/submodule hashes and valid dependency files, bounds native build time at 900 seconds, and invokes the already-tested organizer PPA job runner ONLY after a real executable appears.

This is an intermediate acquisition/preflight checkpoint; no official WNS/TNS/power results or overall contest score.
