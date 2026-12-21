@echo off
chcp 65001 >nul
title 小龙虾 - 停止网关
set "APP=%~dp0"
set "PATH=%APP%node;%APP%openclaw-home;%PATH%"
"%APP%openclaw-home\openclaw.cmd" gateway stop
echo 网关已停止。
pause
