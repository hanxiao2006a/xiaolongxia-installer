@echo off
chcp 65001 >nul
title 小龙虾图形界面
set "APP=%~dp0"
set "PATH=%APP%node;%APP%openclaw-home;%PATH%"
echo ============================================
echo   小龙虾图形界面
echo   正在检查网关，稍后自动打开浏览器控制台
echo   地址: http://127.0.0.1:18789/
echo ============================================
if not exist "%USERPROFILE%\.openclaw\openclaw.json" (
  echo 检测到尚未完成首次配置，先运行配置向导...
  call "%APP%openclaw-home\openclaw.cmd" onboard --install-daemon
)
netstat -ano | findstr /C:":18789 " | findstr /C:"LISTENING" >nul
if errorlevel 1 (
  echo 网关未运行，正在后台启动（最小化窗口，关闭它即停止网关）...
  start "小龙虾网关" /min cmd /c ""%APP%openclaw-home\openclaw.cmd" gateway run"
)
set /a WAIT=0
:waitloop
netstat -ano | findstr /C:":18789 " | findstr /C:"LISTENING" >nul
if not errorlevel 1 goto ready
set /a WAIT+=1
if %WAIT% GEQ 60 goto timeout
timeout /t 1 /nobreak >nul
goto waitloop
:ready
echo 网关已就绪，正在打开图形界面...
call "%APP%openclaw-home\openclaw.cmd" dashboard
if errorlevel 1 start "" "http://127.0.0.1:18789/"
echo 图形界面已在浏览器打开。此窗口可关闭，网关在最小化窗口中继续运行。
timeout /t 3 /nobreak >nul
exit /b 0
:timeout
echo 等待网关超时（60 秒）。请双击「启动小龙虾」查看报错，或检查 18789 端口是否被占用。
pause
exit /b 1
