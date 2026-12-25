# Native organizer Tcl timing gate reached

Author: Uncle Ted.

After isolated dependency resolution and build retries, the official ISPD25 OpenROAD fork executable linked successfully and reported revision `1a29dadda2c06e2cb2f5b09b8f7425778dd88b47`. Executable SHA-256 `0a05f713abb6a80b8da2efc47cae95ce57e8f99d168646299f5234352b3d00be`. Exact source, OpenSTA and ABC source pins unchanged. The optional Python and GUI bindings are disabled; the official contest evaluation uses Tcl only. Official PPA Tcl SHA-256 `6cd77bd64578cb3d2de4af9f206663008db4c4cdea4ed8705a9961ed5976508f`.

Key compatibility gates: organizer-pinned spdlog 1.8.1 (tag resolves cbe9448650176797739dbab13961ef4c07f4290f) required quarantining only conflicting newer spdlog/fmt headers from the isolated Debian sysroot; actual Tcl readline package is used from scoped sysroot to satisfy CLI macro. No official evaluator source patch. `linux-configure-final.sh` records successful compilation configuration; prepare pinned spdlog and quarantine incompatible isolated headers before running. The archive/library manifest, exact Mac route hashes, dependency pins and preflight are in the adjacent files.

## First native timing result (power pending)

Independent Linux replayed route exactly matches Mac champion `a41eb54335d001c034145bab6f12669c78b0ff052e9a6a01118664413bd5824c`.

Unchanged organizer Tcl executed on this exact route and produced:

- TNS −4633.56689453
- WNS −0.91966790

The surrounding bounded compilation+grade timer expired during power reporting (exit 124); this is explicitly a **partial** run, not a complete PPA score. Full power grade is being rerun separately without compile. Hippo visible TNS −1610.013794 and WNS −0.37867799 are better; prior congestion win alone does not imply combined win. No invented power result. 
