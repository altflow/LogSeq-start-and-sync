@echo off
setlocal
cd /d "%~dp0"
call "%~dp0config.bat"

rem ==== ▼ Sync Local → iCloud (shutdown sync) ▼ ====
robocopy "%LOCAL_DIR%" "%ICLOUD_DIR%" /E /XO /FFT /R:1 /W:1
set RC=%errorlevel%

if %RC% GEQ 2 (
    echo [%date% %time%] ERROR %RC%: sync_to_icloud failed >> "%~dp0sync_error.log"
    powershell -Command "[System.Windows.MessageBox]::Show('Failed to sync Local → iCloud. Error code: %RC%','Logseq Sync Error')"
)

endlocal
