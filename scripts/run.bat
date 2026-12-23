@echo off
rem Build (web/dist and listener/pichat-listen.mjs are embedded) and run pichat locally.
rem Usage: scripts\run.bat [data-dir] [listen-addr], default ./data and 127.0.0.1:8080
setlocal
cd /d "%~dp0.."
set CGO_ENABLED=0
echo [run.bat] go build -o bin\pichat.exe ...
go build -trimpath -ldflags "-s -w" -o bin/pichat.exe ./cmd/pichat
if errorlevel 1 exit /b 1
set DATA=%~1
if "%DATA%"=="" set DATA=./data
set LISTEN=%~2
if "%LISTEN%"=="" set LISTEN=127.0.0.1:8080
echo [run.bat] bin\pichat.exe serve --listen %LISTEN% --data %DATA%
bin\pichat.exe serve --listen %LISTEN% --data "%DATA%"
