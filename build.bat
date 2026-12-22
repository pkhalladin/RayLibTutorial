@echo off
rem Usage: build.bat [desktop|web|all]   (default: all)
rem desktop -> build\desktop\<tutorial>.exe   (MSVC from Visual Studio 2026)
rem web     -> build\web, then copied to docs\<tutorial>\ for GitHub Pages
setlocal
set ROOT=%~dp0
set TARGET=%1
if "%TARGET%"=="" set TARGET=all
set VS=C:\Program Files\Microsoft Visual Studio\18\Community
set EMSDK_DIR=C:\Users\pawel\emsdk
set PATH=%VS%\Common7\IDE\CommonExtensions\Microsoft\CMake\CMake\bin;%VS%\Common7\IDE\CommonExtensions\Microsoft\CMake\Ninja;%PATH%

if "%TARGET%"=="web" goto web

echo === desktop ===
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
cmake -S "%ROOT%." -B "%ROOT%build\desktop" -G Ninja -DCMAKE_BUILD_TYPE=Release || exit /b 1
cmake --build "%ROOT%build\desktop" || exit /b 1
if "%TARGET%"=="desktop" goto done

:web
echo === web ===
call "%EMSDK_DIR%\emsdk_env.bat" >nul 2>&1
call emcmake cmake -S "%ROOT%." -B "%ROOT%build\web" -G Ninja -DCMAKE_BUILD_TYPE=Release || exit /b 1
cmake --build "%ROOT%build\web" || exit /b 1
robocopy "%ROOT%build\web\site" "%ROOT%docs" index.html index.js index.wasm /S /NFL /NDL /NJH /NJS /NP
if errorlevel 8 exit /b 1

:done
echo === OK ===
exit /b 0
