@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
if not exist out mkdir out
type nul > sources.txt
for /r src %%f in (*.java) do (
    set "p=%%f"
    echo "!p:\=/!">> sources.txt
)
javac -encoding UTF-8 -cp "lib\*" -d out @sources.txt
if %errorlevel% neq 0 (
    echo Build failed!
    exit /b %errorlevel%
)
del sources.txt
echo Build succeeded! Classes output to out\
