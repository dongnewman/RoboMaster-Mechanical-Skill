@echo off
setlocal
pushd "%~dp0" || exit /b 1
where py.exe >nul 2>&1
if errorlevel 1 goto python
py -3 "rm-mechanical-design\scripts\fetch_manuals.py"
goto done
:python
where python.exe >nul 2>&1
if errorlevel 1 goto missing
python "rm-mechanical-design\scripts\fetch_manuals.py"
goto done
:missing
echo Please install Python 3 first.
popd
pause
exit /b 1
:done
set "rc=%errorlevel%"
popd
if "%rc%"=="0" (echo Manuals ready.) else (echo Some manuals could not be downloaded. See messages above.)
pause
exit /b %rc%
