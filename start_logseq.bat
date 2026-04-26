@echo off
cd /d "%~dp0"
call "%~dp0config.bat"

rem ==== ▼ Startup sync ▼ ====
call "%~dp0sync_from_icloud.bat"

rem ==== ▼ Launch Logseq (wait for real process to exit) ▼ ====
start "" "%LOGSEQ_EXE%"

echo Waiting for Logseq to exit...

:waitloop
tasklist | findstr /i "Logseq.exe" >nul
if %errorlevel%==0 (
    timeout /t 1 >nul
    goto waitloop
)

rem ==== ▼ Shutdown sync ▼ ====
call "%~dp0sync_to_icloud.bat"
