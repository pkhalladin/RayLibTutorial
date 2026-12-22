@echo off
rem Usage: build.bat [desktop|web|all]   (default: all)
rem The same commands as in the videos:
rem   desktop: cmake -S . -B build             + cmake --build build       -> build\Debug\<tutorial>.exe
rem   web:     emcmake cmake -S . -B build-web + cmake --build build-web   -> copied to docs\<tutorial>\ (GitHub Pages)
setlocal
cd /d "%~dp0"
set TARGET=%1
if "%TARGET%"=="" set TARGET=all
set VS=C:\Program Files\Microsoft Visual Studio\18\Community
set EMSDK_DIR=C:\Users\pawel\emsdk

rem vcvars64 = what x64 Native Tools Command Prompt sets up (MSVC + the CMake bundled with Visual Studio)
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
if "%TARGET%"=="web" goto web

echo === desktop ===
cmake -S . -B build || exit /b 1
cmake --build build || exit /b 1
if "%TARGET%"=="desktop" goto done

:web
echo === web ===
call "%EMSDK_DIR%\emsdk_env.bat" >nul 2>&1
call emcmake cmake -S . -B build-web || exit /b 1
cmake --build build-web || exit /b 1
robocopy build-web\site docs index.html index.js index.wasm /S /NFL /NDL /NJH /NJS /NP
if errorlevel 8 exit /b 1

:done
echo === OK ===
exit /b 0
