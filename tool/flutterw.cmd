@echo off
setlocal EnableExtensions EnableDelayedExpansion

if defined WAYFINDER_FLUTTER_SDK (
  set "FLUTTER_SDK=%WAYFINDER_FLUTTER_SDK%"
) else (
  set "FLUTTER_SDK=C:\Users\mmdyl\Programming\freestyle_dojo_flutter\.tools\flutter"
)

if not exist "%FLUTTER_SDK%\bin\flutter.bat" (
  echo Flutter SDK not found at "%FLUTTER_SDK%".
  echo Set WAYFINDER_FLUTTER_SDK to a valid Flutter SDK path and try again.
  exit /b 1
)

if defined WAYFINDER_ENV_FILE (
  set "ENV_FILE=%WAYFINDER_ENV_FILE%"
) else (
  set "ENV_FILE=%~dp0..\.env"
)

set "EXTRA_ARGS="
set "COMMAND=%~1"

if /I "%COMMAND%"=="run" call :append_env_defines
if /I "%COMMAND%"=="build" call :append_env_defines

call "%FLUTTER_SDK%\bin\flutter.bat" %* %EXTRA_ARGS%
exit /b %errorlevel%

:append_env_defines
if not exist "%ENV_FILE%" goto :eof

for /f "usebackq tokens=1,* delims==" %%A in ("%ENV_FILE%") do (
  set "KEY=%%~A"
  set "VALUE=%%~B"
  if defined KEY (
    if not "!KEY:~0,1!"=="#" (
      set "EXTRA_ARGS=!EXTRA_ARGS! --dart-define=!KEY!=!VALUE!"
    )
  )
)

goto :eof
