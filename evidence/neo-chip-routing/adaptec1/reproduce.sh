#!/usr/bin/env bash
# Author: Uncle Ted.
# Usage: bash reproduce.sh [directory for generated data and results]
set -euo pipefail
export LC_ALL=C
src="$(cd -- "$(dirname -- "$0")" && pwd)"
work="${1:-./neo-routing-run}"
mkdir -p -- "$work"
cd -- "$work"
curl -fsSL 'https://www.ispd.cc/contests/07/rcontest/benchmark/adaptec1.capo70.3d.35.50.90.gr.gz' -o adaptec.gz
curl -fsSL 'https://www.ispd.cc/contests/08/eval2008.zip' -o eval.zip
sha256sum -c <<'HASHES'
f6b01a2f28385d47c2cde90e19ad5329d96d80bdd0ddc35c97bd06d40356a2c9  adaptec.gz
a33fb66740ca89c53feef208e16a05f6f228d52ca31e4e5ea3c74a991d6cf58c  eval.zip
HASHES
gzip -dc adaptec.gz >adaptec
unzip -oq eval.zip
g++ -O3 -std=c++20 "$src/neo_route.cpp" -o neo_route
g++ -O3 -std=c++20 -Wno-return-type "$src/neo_overlay.cpp" -o neo_overlay
perl eval2008/eval2008.pl eval2008/3d.txt eval2008/3ds1.txt >fixture_zero.check
perl eval2008/eval2008.pl eval2008/3d.txt eval2008/3ds2.txt >fixture_spill.check
grep -Eq '[[:space:]]0[[:space:]]+0[[:space:]]+14[[:space:]]*$' fixture_zero.check
grep -Eq '[[:space:]]1[[:space:]]+1[[:space:]]+2[[:space:]]*$' fixture_spill.check
{ time ./neo_route adaptec baseline.route; } 2>baseline.summary
perl eval2008/eval2008.pl adaptec baseline.route >baseline.check 2>&1
grep -Eq '[[:space:]]4741898[[:space:]]+400[[:space:]]+6605226[[:space:]]*$' baseline.check
! grep -Ei 'error|unrouted|not attached' baseline.check
{ time ./neo_overlay adaptec overlay.route 1000000; } 2>overlay.summary
perl eval2008/eval2008.pl adaptec overlay.route >overlay.check 2>&1
grep -Eq '[[:space:]]877748[[:space:]]+66[[:space:]]+7400758[[:space:]]*$' overlay.check
! grep -Ei 'error|unrouted|not attached' overlay.check
grep -F 'evaluated=1000000 unchanged_proposals=69061 accepted_updates=134211' overlay.summary
grep -F 'disconnected_nets=0' overlay.summary
sha256sum baseline.route overlay.route
cat baseline.check overlay.check
