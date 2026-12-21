@echo off
chcp 65001 >nul
title 小龙虾 - 打开控制台
set "APP=%~dp0"
set "PATH=%APP%node;%APP%openclaw-home;%PATH%"
"%APP%openclaw-home\openclaw.cmd" dashboard
