#!/usr/bin/env bash
# Author: Uncle Ted.
# Run in the earlier reproduction scratch directory, or pass its path.
set -euo pipefail
export LC_ALL=C
src="$(cd -- "$(dirname -- "$0")" && pwd)"
cd -- "${1:-./neo-routing-run}"
sha256sum -c <<'HASHES'
30bd00714105a1694484d3c3c83bf936b2ff697cc9ec4d5b61ce5166e077b7cb  adaptec
6fcb36a431163f40cffa9b7ed9a3355c8d0dd6ff4fbdcf2aabdd7591a5c4a8d3  eval2008/eval2008.pl
HASHES
for item in neo_fresh neo_fresh_tournament neo_synchronized neo_fresh_overlay; do
  g++ -O3 -std=c++20 -pthread -Wno-return-type "$src/$item.cpp" -o "$item"
done
./neo_fresh adaptec fresh-notes.route 2>fresh-notes.summary
for n in 1 2 3; do
  ./neo_fresh_tournament adaptec - "$n" 2>"fresh-${n}.summary" | gzip -1n >"fresh-${n}.route.gz"
done
./neo_synchronized adaptec 2>fresh-sync.summary | gzip -1n >fresh-sync.route.gz
echo '5ec6731704eb6ad9357ae355c0e691e21eeb1e275eab150ea8ab500fc7a62299  fresh-notes.route' | sha256sum -c
check_gzip() {
  local expected=$1 name=$2
  test "$(gzip -dc "$name" | sha256sum | awk '{print $1}')" = "$expected"
}
check_gzip 03e22750b6f2de3bef3bf33837142bc43b83e27bf795c2d279e66ad80a6d508a fresh-1.route.gz
check_gzip 56de70bb32449aaa3d29c0fa49f1228edbbd15ad6eda596073d35742cb9cba50 fresh-2.route.gz
check_gzip d1d7e53264b7eedb63ac8d3ff36122aab78708dbe2d6153da3f8a8ab3c4c2122 fresh-3.route.gz
check_gzip 27708b6af68631a111e1fe9b4bafc63dc8d913be3841126f099f9f4742dd6579 fresh-sync.route.gz
for n in fresh-notes fresh-1 fresh-2 fresh-3 fresh-sync; do
  if test "$n" = fresh-notes;then route="$n.route";else route="$n.route.gz";fi
  perl eval2008/eval2008.pl adaptec "$route" >"$n.check" 2>&1
  ! grep -Ei 'error|unrouted|not attached' "$n.check"
  cat "$n.check"
done
./neo_fresh_overlay adaptec <(gzip -dc fresh-2.route.gz) <(gzip -dc fresh-3.route.gz) <(gzip -dc fresh-1.route.gz) fresh-notes.route <(gzip -dc fresh-sync.route.gz) 2>fresh-composite.summary | gzip -1n >fresh-composite.route.gz
check_gzip 9da0c4bc030502f7a4069f412de9173ef7f29a98b91ab3996404c54937662960 fresh-composite.route.gz
perl eval2008/eval2008.pl adaptec fresh-composite.route.gz >fresh-composite.check 2>&1
! grep -Ei 'error|unrouted|not attached' fresh-composite.check
grep -Eq '[[:space:]]242060[[:space:]]+36[[:space:]]+6745184[[:space:]]*$' fresh-composite.check
cat fresh-composite.check
