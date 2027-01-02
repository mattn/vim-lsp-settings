@echo off

setlocal

if not %PROCESSOR_ARCHITECTURE%==AMD64 (
  echo %PROCESSOR_ARCHITECTURE% is not supported
  exit /b 1
)

set version=271.6135.0

curl -L -o server.zip "https://download.jetbrains.com/language-server/kotlin-server/%version%/kotlin-server-%version%.win.zip"
call "%~dp0\run_unzip.cmd" server.zip
del server.zip
