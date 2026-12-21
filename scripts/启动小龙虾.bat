@echo off
chcp 65001 >nul
title 小龙虾 - 启动网关
set "APP=%~dp0"
set "PATH=%APP%node;%APP%openclaw-home;%PATH%"
echo ============================================
echo   小龙虾一键安装版 - 正在启动网关
echo   控制台地址: http://127.0.0.1:18789/
echo   关闭此窗口 = 停止网关
echo ============================================
if not exist "%USERPROFILE%\.openclaw\openclaw.json" (
  echo 检测到尚未完成首次配置，先运行配置向导...
  call "%APP%openclaw-home\openclaw.cmd" onboard --install-daemon
)
"%APP%openclaw-home\openclaw.cmd" gateway run
pause
