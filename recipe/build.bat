@echo on

cmake -GNinja ^
    -DCMAKE_DISABLE_FIND_PACKAGE_LATEX=ON ^
    -DCMAKE_DISABLE_FIND_PACKAGE_GLUT=ON ^
    %CMAKE_ARGS% ^
    -S source -B build
if errorlevel 1 exit 1

cmake --build build --target install
if errorlevel 1 exit 1

:: Upstream installs docs to the prefix root on Windows, which clobbers other packages
mkdir "%LIBRARY_PREFIX%\share\doc\gl2ps"
for %%f in (README.txt COPYING.LGPL COPYING.GL2PS gl2psTest.c gl2psTestSimple.c) do (
    move "%LIBRARY_PREFIX%\%%f" "%LIBRARY_PREFIX%\share\doc\gl2ps\" || exit 1
)
