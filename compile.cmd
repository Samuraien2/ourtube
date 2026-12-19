@echo off
cmake --preset msvc
cmake --build build --config Release

set DIR=build\Release

windeployqt "%DIR%\OurTube.exe" --release --no-system-d3d-compiler --no-system-dxc-compiler --no-compiler-runtime --no-opengl-sw --no-translations --no-network --no-svg
rd /s /q "%DIR%\imageformats"