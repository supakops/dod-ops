@echo off
rem Builds DODOPS.exe (x64, no dependency) in the folder given as first argument, default: build\launcher
setlocal
cd /d "%~dp0"
set "OUT=%~1"
if "%OUT%"=="" set "OUT=%~dp0build"
if not exist "%OUT%" mkdir "%OUT%"
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" >nul || exit /b 1
rc /nologo /fo "%OUT%\launcher.res" launcher.rc || exit /b 1
cl /nologo /utf-8 /std:c11 /O2 /MT /W3 /D_CRT_SECURE_NO_WARNINGS %LAUNCHER_FLAGS% /Fo"%OUT%\launcher.obj" /Fe"%OUT%\DODOPS.exe" launcher.c "%OUT%\launcher.res" /link /SUBSYSTEM:WINDOWS /INCREMENTAL:NO || exit /b 1