@echo off
setlocal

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

"%FLUTTER_SDK%\bin\flutter.bat" %*
