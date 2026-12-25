#!/usr/bin/env bash
# Author: Uncle Ted.
# Run after reproduce.sh. Pass its working directory.
set -euo pipefail
export LC_ALL=C
src="$(cd -- "$(dirname -- "$0")" && pwd)"
cd -- "${1:-./neo-routing-run}"
sha256sum -c <<'HASHES'
30bd00714105a1694484d3c3c83bf936b2ff697cc9ec4d5b61ce5166e077b7cb  adaptec
03beedd7c8a0dca304569e8171eea2fdcbf233c0d517ec4f1f77c988b8769392  overlay.route
6fcb36a431163f40cffa9b7ed9a3355c8d0dd6ff4fbdcf2aabdd7591a5c4a8d3  eval2008/eval2008.pl
HASHES
g++ -O3 -std=c++20 -Wno-return-type "$src/neo_round2.cpp" -o neo_round2
{ time ./neo_round2 adaptec overlay.route overlay2.route 1000000; } 2>overlay2.summary
perl eval2008/eval2008.pl adaptec overlay2.route >overlay2.check 2>&1
grep -Eq '[[:space:]]618336[[:space:]]+54[[:space:]]+7377484[[:space:]]*$' overlay2.check
! grep -Ei 'error|unrouted|not attached' overlay2.check
grep -F 'evaluations=1000000 unchanged_proposals=22652' overlay2.summary
grep -F 'disconnected_nets=0' overlay2.summary
sha256sum overlay2.route
cat overlay2.check
