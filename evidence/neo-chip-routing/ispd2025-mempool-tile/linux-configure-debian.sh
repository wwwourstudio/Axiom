#!/bin/bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "$here"
test "$(git -C source rev-parse HEAD)" = 1a29dadda2c06e2cb2f5b09b8f7425778dd88b47
test "$(git -C source/src/sta rev-parse HEAD)" = aa598a2f14c5c142e90391a69988523505e7db3d
test "$(git -C source/third-party/abc rev-parse HEAD)" = ef5389d31526003c2ebd7e6d6d6fe3848a20f0a2
sys="$here/apt/sysroot/usr"
py=/opt/codex/runtimes/codex-primary-runtime/dependencies/python
lib="$sys/lib/x86_64-linux-gnu"
export PATH="$sys/bin:$PATH"
export LD_LIBRARY_PATH="$here/ortools/lib:$lib:$here/cudd/lib"
export SWIG_LIB="$sys/share/swig/4.3.0"
export BISON_PKGDATADIR="$sys/share/bison"
export M4="$sys/bin/m4"
export CMAKE_PREFIX_PATH="$here/ortools:$here/cudd:$sys:$lib/cmake"
cm="$here/tools/py/cmake/data/bin/cmake"
"$cm" -S source -B build-debian -G Ninja -DCMAKE_BUILD_TYPE=Release \
 -DCMAKE_MAKE_PROGRAM="$here/tools/py/bin/ninja" -DENABLE_TESTS=OFF -DUSE_SYSTEM_BOOST=ON -DLINK_TIME_OPTIMIZATION=OFF \
 -Dortools_ROOT="$here/ortools" -DCUDD_DIR="$here/cudd" -DLEMON_INCLUDE_DIR="$sys/include" -DLEMON_LIBRARY="$lib/liblemon.a" \
 -DCMAKE_INSTALL_PREFIX="$here/installed" -DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
 "-DCMAKE_LIBRARY_PATH=$lib" "-DCMAKE_INCLUDE_PATH=$sys/include" \
 -DSWIG_EXECUTABLE="$sys/bin/swig" -DBISON_EXECUTABLE="$sys/bin/bison" -DFLEX_EXECUTABLE="$sys/bin/flex" \
 -DTCL_HEADER="$sys/include/tcl8.6/tcl.h" -DTCL_INCLUDE_PATH="$sys/include/tcl8.6" -DTCL_LIBRARY=/usr/lib/x86_64-linux-gnu/libtcl8.6.so \
 -DTCL_TCLSH=/usr/bin/tclsh8.6 -DEigen3_DIR="$sys/share/eigen3/cmake" \
 -DPython3_ROOT_DIR="$py" -DPython3_EXECUTABLE="$py/bin/python" \
 -DPython3_INCLUDE_DIR="$py/include/python3.12" -DPython3_LIBRARY="$py/lib/libpython3.12.so" > configure-debian.log 2>&1
"$cm" --build build-debian --target openroad --parallel 2 > build-debian.log 2>&1
test -x build-debian/src/openroad
build-debian/src/openroad -version
cd ..
python run_ppa.py --job ppa-linux-native-debian --openroad "$here/build-debian/src/openroad"
