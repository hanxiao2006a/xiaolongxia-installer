@echo off
chcp 65001 >nul
title 小龙虾 - 检查更新
set "APP=%~dp0"
set "PATH=%APP%node;%APP%openclaw-home;%PATH%"
echo 当前版本:
"%APP%openclaw-home\openclaw.cmd" --version
echo.
echo 正在检查更新（官方更新器）...
"%APP%openclaw-home\openclaw.cmd" update status
echo.
set /p GO=发现新版本时输入 Y 立即更新，其他键退出: 
if /i "%GO%"=="Y" "%APP%openclaw-home\openclaw.cmd" update
pause
