#!/bin/bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "$here"
test "$(git -C source rev-parse HEAD)" = 1a29dadda2c06e2cb2f5b09b8f7425778dd88b47
test "$(git -C source/src/sta rev-parse HEAD)" = aa598a2f14c5c142e90391a69988523505e7db3d
test "$(git -C source/third-party/abc rev-parse HEAD)" = ef5389d31526003c2ebd7e6d6d6fe3848a20f0a2
test -x env/bin/swig
test -x env/bin/ninja
test -x env/bin/cmake
test -f cudd/include/cudd.h
test -f ortools/lib/libortools.so.9.11.4210
export PATH="$here/env/bin:$PATH"
export LD_LIBRARY_PATH="$here/ortools/lib:$here/env/lib:$here/cudd/lib"
export CMAKE_PREFIX_PATH="$here/ortools:$here/cudd:$here/env"
export CMAKE_BUILD_PARALLEL_LEVEL=2
env/bin/cmake -S source -B build -G Ninja -DCMAKE_BUILD_TYPE=Release \
 -DENABLE_TESTS=OFF -DUSE_SYSTEM_BOOST=ON -DLINK_TIME_OPTIMIZATION=OFF \
 -Dortools_ROOT="$here/ortools" -DCUDD_DIR="$here/cudd" \
 -DCMAKE_INSTALL_PREFIX="$here/installed" -DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
 -DPython3_ROOT_DIR="$here/env" -DCMAKE_MAKE_PROGRAM="$here/env/bin/ninja" > configure.log 2>&1
timeout 900 env/bin/cmake --build build --target openroad --parallel 2 > build.log 2>&1
test -x build/src/openroad
build/src/openroad -version
cd ..
python run_ppa.py --job ppa-linux-native --openroad "$here/build/src/openroad"
