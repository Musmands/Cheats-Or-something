@echo off
set "Log=%~dp0Log.txt"
set "CurrentDate=%DATE:~10,4%-%DATE:~4,2%-%DATE:~7,2%"
set "CurrentTime=%TIME:~0,8%"

set "Script=%~dp0Turn.ahk"
set "AHKV2=%~dp0AutoHotkey_2.0.19"
set "AHK32=%AHKV2%\AutoHotkey32.exe"
set "AHK64=%AHKV2%\AutoHotkey64.exe"

echo > "%Log%"
echo Starting Operation at %CurrentDate% %CurrentTime% >> "%Log%"

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Not running as administrator >> "%Log%"
) else (
    echo Got Admin!!! >> "%Log%"
)

if defined ProgramFiles(x86) (
    set "AHK=%AHK64%"
    echo 64-bit Windows >> "%Log%"
) else (
    set "AHK=%AHK32%"
    echo 32-bit Windows >> "%Log%"
)

echo Using %AHK% >> "%Log%"

if not exist "%AHK%" echo AHK EXE NOT FOUND >> "%Log%"
if not exist "%Script%" echo SCRIPT NOT FOUND >> "%Log%"

call "%AHK%" "%Script%"

echo Operation Done >> "%Log%"
exit /b
