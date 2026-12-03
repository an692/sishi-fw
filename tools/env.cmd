@echo off
REM 在命令行里先执行本脚本，把本工程需要的工具挂到 PATH 上。
REM 用法：  call tools\env.cmd
REM 说明：  PowerShell 执行策略禁用了 .ps1，所以这里用 .cmd。

set "WS=C:\Users\Administrator\Documents\deepseek-harness\default-workspace"
set "PY=%WS%\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe"
if not exist "%PY%" set "PY=C:\Users\Administrator\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\python\python.exe"

set "PATH=%WS%\_tools\git\cmd;%PATH%"
set "PYTHONPATH=%WS%\_tools;%PYTHONPATH%"

REM 本机 git 全局配置写不进用户目录，且默认 schannel 后端在沙箱里拿不到 TLS 凭证。
REM 本仓库已在 .git/config 里设 http.sslBackend=openssl；操作其他仓库时显式带上：
REM     git -c http.sslBackend=openssl clone <url>
doskey gitx=git -c http.sslBackend=openssl $*

echo [env] python = %PY%
echo [env] git    = %WS%\_tools\git\cmd\git.exe
echo [env] esptool: %PY% -m esptool
echo [env] 串口读取示例：
echo        "%PY%" -m esptool --port COM5 --baud 115200 read_flash 0 0x400000 dump.bin
