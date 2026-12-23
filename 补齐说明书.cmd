@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "wherecmd=%SystemRoot%\System32\where.exe"
for /f "delims=" %%P in ('"%wherecmd%" $PATH:py.exe 2^>nul') do (
    "%%P" -3 -I -c "import sys; sys.exit(sys.version_info < (3, 8))" >nul 2>&1
    if not errorlevel 1 (
        "%%P" -3 -I "rm-mechanical-design\scripts\fetch_manuals.py"
        goto done
    )
)
for /f "delims=" %%P in ('"%wherecmd%" $PATH:python.exe 2^>nul') do (
    "%%P" -I -c "import sys; sys.exit(sys.version_info < (3, 8))" >nul 2>&1
    if not errorlevel 1 (
        "%%P" -I "rm-mechanical-design\scripts\fetch_manuals.py"
        goto done
    )
)
echo Please install Python 3.8 or later and add it to PATH.
popd
pause
exit /b 1
:done
set "rc=%errorlevel%"
popd
if "%rc%"=="0" (echo Manuals ready.) else (echo Some manuals could not be downloaded. See messages above.)
pause
exit /b %rc%
