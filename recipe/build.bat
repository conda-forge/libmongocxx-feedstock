@echo on

cmake %CMAKE_ARGS% -S . -B build ^
    -G Ninja ^
    -DCMAKE_BUILD_TYPE=Release ^
    -DCMAKE_PREFIX_PATH=%LIBRARY_PREFIX% ^
    -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
    -DBUILD_SHARED_LIBS=ON ^
    -DBUILD_SHARED_AND_STATIC_LIBS=OFF ^
    -DENABLE_TESTS=OFF ^
    -DENABLE_UNINSTALL=OFF ^
    -DBUILD_VERSION=%PKG_VERSION%
if errorlevel 1 exit 1

cmake --build build --config Release
if errorlevel 1 exit 1

cmake --install build --config Release
if errorlevel 1 exit 1
