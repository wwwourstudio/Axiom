# Exact evaluator build: Debian fallback

Author: Uncle Ted.

Conda scope-only solve was attempted and failed dependency resolution after metadata fetch. A user-owned Debian package sysroot succeeded instead. The organizer's pinned CMake 3.24.2 and Ninja 1.13.2 were fetched into workspace; official OR-Tools 9.11 binary, exact OpenSTA and ABC source pins, CUDD 3.0.0 library and header, and Debian dev/runtime packages were prepared without system installation. CUDD library-only make avoided missing unrelated PDF/manual build tools; checkout source diff was empty.

Relevant Debian packages include Boost 1.83 headers/serialization/thread/system/atomic/chrono/date-time libraries, Eigen 3.4, LEMON 1.3.1, spdlog/fmt, Tcl8.6 headers, SWIG 4.3, Bison 3.8, Flex, and m4. The Debian LEMON package's hardcoded system paths and OpenSTA Tcl header lookup were explicitly overridden to the extracted workspace. The official source was not patched.

Actual CMake configure completed, generated Ninja build graph and native compile began. `linux-configure-debian.sh` records the working configuration, with explicit source provenance guards added for replay. Run from the existing `ppa-build/` preparation folder. Current dependency/sysroot setup can be recovered using a signed Debian trixie package index and package downloads/extraction under `ppa-build/apt/`. No root package-manager install. The script uses existing cloud Python 3.12 development runtime and the actual isolated package paths. Build progress is intermediate; do not represent a generated target graph as a finished executable or STA run.

No official WNS/TNS/power values until executable produced and unchanged organizer Tcl successfully grades exact SHA-verified route. 
