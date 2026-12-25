#!/bin/bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "$here"
sys="$here/apt/sysroot/usr"
py=/opt/codex/runtimes/codex-primary-runtime/dependencies/python
lib="$sys/lib/x86_64-linux-gnu"
export PATH="$sys/bin:$PATH"
export LD_LIBRARY_PATH="$here/ortools/lib:$lib:$here/cudd/lib"
export SWIG_LIB="$sys/share/swig/4.3.0"
export BISON_PKGDATADIR="$sys/share/bison"
export M4="$sys/bin/m4"
export CMAKE_PREFIX_PATH="$here/spdlog:$here/ortools:$here/cudd:$sys:$lib/cmake"
cm="$here/tools/py/cmake/data/bin/cmake"
"$cm" -S source -B build-debian -G Ninja -DCMAKE_BUILD_TYPE=Release \
 -Dspdlog_DIR="$here/spdlog/lib/cmake/spdlog" -DCMAKE_MAKE_PROGRAM="$here/tools/py/bin/ninja" -DENABLE_TESTS=OFF -DBUILD_PYTHON=OFF -DUSE_SYSTEM_BOOST=ON -DLINK_TIME_OPTIMIZATION=OFF \
 -Dortools_ROOT="$here/ortools" -DCUDD_DIR="$here/cudd" -DLEMON_INCLUDE_DIR="$sys/include" -DLEMON_LIBRARY="$lib/liblemon.a" \
 -DCMAKE_INSTALL_PREFIX="$here/installed" -DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
 "-DCMAKE_LIBRARY_PATH=$lib" "-DCMAKE_INCLUDE_PATH=$sys/include" \
 -DSWIG_EXECUTABLE="$sys/bin/swig" -DBISON_EXECUTABLE="$sys/bin/bison" -DFLEX_EXECUTABLE="$sys/bin/flex" \
 -DTCL_READLINE_LIBRARY="$sys/lib/tcltk/x86_64-linux-gnu/tclreadline2.4.0/libtclreadline.so" -DTCL_READLINE_H="$sys/include/x86_64-linux-gnu" -DTCL_HEADER="$sys/include/tcl8.6/tcl.h" -DTCL_INCLUDE_PATH="$sys/include/tcl8.6" -DTCL_LIBRARY=/usr/lib/x86_64-linux-gnu/libtcl8.6.so \
 -DTCL_TCLSH=/usr/bin/tclsh8.6 -DEigen3_DIR="$sys/share/eigen3/cmake" \
 -DPython3_ROOT_DIR="$py" -DPython3_EXECUTABLE="$py/bin/python" \
 -DPython3_INCLUDE_DIR="$py/include/python3.12" -DPython3_LIBRARY="$py/lib/libpython3.12.so" > configure-debian.log 2>&1
"$cm" --build build-debian --target openroad --parallel "${NEO_BUILD_THREADS:-2}" > build-debian.log 2>&1
test -x build-debian/src/openroad
build-debian/src/openroad -version
cd ..
python run_ppa.py --job ppa-linux-native-debian --openroad "$here/build-debian/src/openroad"
