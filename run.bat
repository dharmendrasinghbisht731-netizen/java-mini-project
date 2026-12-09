@echo off
setlocal
cd /d "%~dp0"
if not exist out\com\medicare\MediCareApp.class (
    call build.bat
    if %errorlevel% neq 0 exit /b %errorlevel%
)
java -cp "out;lib\*" com.medicare.MediCareApp
