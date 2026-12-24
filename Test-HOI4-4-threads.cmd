@echo off
setlocal
rem Run just this session with four task workers and the active HOI4 playset.
set "game=%ProgramFiles(x86)%\Steam\steamapps\common\Hearts of Iron IV"
if not exist "%game%\hoi4.exe" (
    echo HOI4 was not found in the Steam installation directory.
    pause
    exit /b 1
)
if /i "%~1"=="--check" (
    echo Found "%game%\hoi4.exe". Test argument is -threads=4.
    exit /b 0
)
tasklist /FI "IMAGENAME eq hoi4.exe" /NH | findstr /I /B /L "hoi4.exe" >nul
if not errorlevel 1 (
    echo Please close the existing HOI4 session first.
    pause
    exit /b 1
)
pushd "%game%" || exit /b 1
start "" "%game%\hoi4.exe" -threads=4
popd
