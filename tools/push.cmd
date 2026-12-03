@echo off
REM Push helper. Token comes from the environment; it is never written to disk.
REM Usage:
REM    set GITHUB_TOKEN=github_pat_xxx
REM    tools\push.cmd
REM Revoke the token on GitHub when done.
REM NOTE: keep this file ASCII-only and CRLF, otherwise cmd.exe misparses it.

setlocal
if "%GITHUB_TOKEN%"=="" (
  echo [ERROR] GITHUB_TOKEN is not set
  exit /b 1
)

set "REPO=%~dp0.."
set "GIT=%REPO%\..\_tools\git\cmd\git.exe"
set "URL=https://an692:%GITHUB_TOKEN%@github.com/an692/sishi-fw.git"

echo [1/2] push main
"%GIT%" -C "%REPO%" -c http.sslBackend=openssl push "%URL%" main
if errorlevel 1 goto fail

echo [2/2] push tags
"%GIT%" -C "%REPO%" -c http.sslBackend=openssl push "%URL%" --tags
if errorlevel 1 goto fail

"%GIT%" -C "%REPO%" remote set-url origin https://github.com/an692/sishi-fw.git
echo Done. Revoke the token on GitHub.
exit /b 0

:fail
echo [FAIL] check token permission (Contents: Read and write) and that the repo exists.
exit /b 1
