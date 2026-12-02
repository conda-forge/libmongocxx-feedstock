#!/bin/bash
set -euxo pipefail

cmake ${CMAKE_ARGS} -S . -B build \
      -G Ninja \
      -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_PREFIX_PATH="${PREFIX}" \
      -DCMAKE_INSTALL_PREFIX="${PREFIX}" \
      -DBUILD_SHARED_LIBS=ON \
      -DBUILD_SHARED_AND_STATIC_LIBS=OFF \
      -DENABLE_TESTS=OFF \
      -DENABLE_UNINSTALL=OFF \
      -DBUILD_VERSION="${PKG_VERSION}"

cmake --build build --config Release
cmake --install build --config Release
