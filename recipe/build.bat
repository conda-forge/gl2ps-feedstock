@echo on

cmake -GNinja ^
    -DCMAKE_DISABLE_FIND_PACKAGE_LATEX=ON ^
    -DCMAKE_DISABLE_FIND_PACKAGE_GLUT=ON ^
    %CMAKE_ARGS% ^
    -S source -B build
if errorlevel 1 exit 1

cmake --build build --target install
if errorlevel 1 exit 1
