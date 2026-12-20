@echo off
REM Writes the SHA-256 checksums of both .exe files to SHA256SUMS.txt.

powershell -NoProfile -Command "Get-FileHash '%~dp0TaskbarAutoHide.exe','%~dp0TaskbarAutoHideSettings.exe' | ForEach-Object { $_.Hash + '  ' + (Split-Path $_.Path -Leaf) } | Set-Content '%~dp0SHA256SUMS.txt'"
if errorlevel 1 (
    echo Could not create SHA256SUMS.txt. Run build.bat first.
    pause
    exit /b 1
)

type "%~dp0SHA256SUMS.txt"
echo.
echo Saved to SHA256SUMS.txt.
pause
