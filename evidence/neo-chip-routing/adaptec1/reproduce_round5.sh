#!/usr/bin/env bash
# Author: Uncle Ted.
# Run after Round 4, in the scratch working directory with all fork route files.
set -euo pipefail
export LC_ALL=C
src="$(cd -- "$(dirname -- "$0")" && pwd)"
cd -- "${1:-./neo-routing-run}"
sha256sum -c <<'HASHES'
30bd00714105a1694484d3c3c83bf936b2ff697cc9ec4d5b61ce5166e077b7cb  adaptec
6fcb36a431163f40cffa9b7ed9a3355c8d0dd6ff4fbdcf2aabdd7591a5c4a8d3  eval2008/eval2008.pl
3f42f6213a9be3212d90ef3d4ec1a538dc76f499c114c28f528043d61ebf20f7  overlay3.route
380c9fc21f190464d1ade4e2136e7ec2881ad2e847f41472dc2a4a7deda68c16  fork4-3.route
1508f63a5c8eac8008dfd7d7f3be5f9e56a59b1b863c52f64c2fb10c4913fb94  fork4-2.route
421cab2a71f01dfbb7258c194a35c4ce88414c677c7e110706762a8123c13c03  fork4-0.route
ef0783aa71f4a82a4ac7d25df588e1fc2181dcf906c839df2f453a1cc49d8a2d  fork4-1.route
HASHES
perl eval2008/eval2008.pl adaptec fork4-3.route >fork4-3.check 2>&1
grep -Eq '[[:space:]]498086[[:space:]]+44[[:space:]]+7529275[[:space:]]*$' fork4-3.check
! grep -Ei 'error|unrouted|not attached' fork4-3.check
g++ -O3 -std=c++20 -Wno-return-type "$src/neo_round5.cpp" -o neo_round5
{ time ./neo_round5 adaptec fork4-3.route overlay3.route overlay5.route 1000000 498086 44 7529275 fork4-2.route fork4-0.route fork4-1.route; } 2>overlay5.summary
echo '8fcca9379ddbd23d1e746d4a041f2491bfad7934bdd58773d1cc0ec666fdcffa  overlay5.route' | sha256sum -c
perl eval2008/eval2008.pl adaptec overlay5.route >overlay5.check 2>&1
grep -Eq '[[:space:]]430100[[:space:]]+42[[:space:]]+7487562[[:space:]]*$' overlay5.check
! grep -Ei 'error|unrouted|not attached' overlay5.check
grep -F 'evaluations=1000000 accepted=9907' overlay5.summary
grep -F 'disconnected_nets=0' overlay5.summary
cat overlay5.check
