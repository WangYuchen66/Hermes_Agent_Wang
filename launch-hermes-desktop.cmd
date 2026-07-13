@echo off
setlocal

set "HERMES_ROOT=%~dp0"
set "HERMES_HOME=%~dp0workspace"
set "HERMES_DESKTOP_HERMES_ROOT=%~dp0"
set "HERMES_DESKTOP_CWD=%~dp0"
set "HERMES_EXE=%~dp0apps\desktop\release\win-unpacked\Hermes.exe"

if not exist "%HERMES_EXE%" (
  echo Hermes Desktop has not been built yet:
  echo   %HERMES_EXE%
  echo.
  echo Build it with:
  echo   npm.cmd run build --workspace apps/desktop
  echo   npm.cmd run builder --workspace apps/desktop -- --dir
  pause
  exit /b 1
)

start "" "%HERMES_EXE%"
exit /b 0
