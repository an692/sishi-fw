@echo off
REM 推送脚本：令牌从环境变量读取，不落盘。
REM 用法：
REM    set GITHUB_TOKEN=github_pat_xxx
REM    tools\push.cmd
REM 推送完成后请到 GitHub 撤销该令牌。

setlocal
if "%GITHUB_TOKEN%"=="" (
  echo [错误] 未设置 GITHUB_TOKEN 环境变量
  exit /b 1
)

set "REPO=%~dp0.."
set "GIT=%REPO%\..\_tools\git\cmd\git.exe"
set "URL=https://an692:%GITHUB_TOKEN%@github.com/an692/sishi-fw.git"

echo [1/3] 推送 main
"%GIT%" -C "%REPO%" -c http.sslBackend=openssl push -u "%URL%" main
if errorlevel 1 goto fail

echo [2/3] 推送标签
"%GIT%" -C "%REPO%" -c http.sslBackend=openssl push "%URL%" --tags
if errorlevel 1 goto fail

echo [3/3] 清理：把 remote 改回不含令牌的地址
"%GIT%" -C "%REPO%" remote set-url origin https://github.com/an692/sishi-fw.git
echo.
echo 完成。到 https://github.com/an692/sishi-fw 确认，然后撤销令牌。
exit /b 0

:fail
echo [失败] 推送出错，检查令牌权限（Contents: Read and write）与仓库是否已创建。
exit /b 1
