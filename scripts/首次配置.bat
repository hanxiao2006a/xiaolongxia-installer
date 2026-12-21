@echo off
chcp 65001 >nul
title 小龙虾 - 首次配置
set "APP=%~dp0"
set "PATH=%APP%node;%APP%openclaw-home;%PATH%"
echo ============================================
echo   小龙虾首次配置向导
echo   按提示选择模型服务商并粘贴 API Key
echo   （如 DeepSeek / 通义千问 / OpenAI 等）
echo ============================================
"%APP%openclaw-home\openclaw.cmd" onboard --install-daemon
echo.
echo 配置完成！双击桌面的「启动小龙虾」即可开始使用。
pause
