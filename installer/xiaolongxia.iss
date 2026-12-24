; 小龙虾一键安装版 — OpenClaw 一键安装程序 (Inno Setup 6)
; 由 GitHub Actions windows-latest 构建：payload\node (Node 24.24.0 LTS) + payload\openclaw-home (npm 全局式安装 openclaw@2026.12.16)
#define MyAppName "小龙虾一键安装版"
#define MyAppVersion "2026.12.16"
#define MyInstallerVersion "2026.12.16.1"
#define MyAppPublisher "韩晓寒"
#define MyAppURL "https://github.com/hanxiao2006a/xiaolongxia-installer"

[Setup]
AppId={{8F3A2C41-6B7D-4E9A-B512-9D2F7A1C0E55}
AppName={#MyAppName}
AppVersion={#MyInstallerVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
DefaultDirName=C:\OpenClaw
DefaultGroupName=小龙虾一键安装版
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=Xiaolongxia-Setup-v{#MyInstallerVersion}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
MinVersion=10.0
UninstallDisplayName=小龙虾一键安装版 v{#MyInstallerVersion} (OpenClaw {#MyAppVersion})
InfoAfterFile=..\scripts\安装完成说明.txt

[Languages]
Name: "chinesesimp"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"

[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式（小龙虾图形界面 / 启动小龙虾 / 打开控制台）"; GroupDescription: "附加任务："; Flags: checkedonce
Name: "autostart"; Description: "开机自动启动网关（登录 Windows 后自动运行）"; GroupDescription: "附加任务："; Flags: unchecked

[Files]
Source: "..\payload\node\*"; DestDir: "{app}\node"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\payload\openclaw-home\*"; DestDir: "{app}\openclaw-home"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "..\scripts\启动小龙虾.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\scripts\打开控制台.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\scripts\小龙虾图形界面.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\scripts\停止网关.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\scripts\首次配置.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\scripts\检查更新.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\scripts\安装完成说明.txt"; DestDir: "{app}"; Flags: ignoreversion isreadme

[Icons]
Name: "{group}\启动小龙虾"; Filename: "{app}\启动小龙虾.bat"; WorkingDir: "{app}"
Name: "{group}\小龙虾图形界面"; Filename: "{app}\小龙虾图形界面.bat"; WorkingDir: "{app}"
Name: "{group}\打开控制台"; Filename: "{app}\打开控制台.bat"; WorkingDir: "{app}"
Name: "{group}\停止网关"; Filename: "{app}\停止网关.bat"; WorkingDir: "{app}"
Name: "{group}\首次配置"; Filename: "{app}\首次配置.bat"; WorkingDir: "{app}"
Name: "{group}\检查更新"; Filename: "{app}\检查更新.bat"; WorkingDir: "{app}"
Name: "{group}\卸载小龙虾一键安装版"; Filename: "{uninstallexe}"
Name: "{autodesktop}\启动小龙虾"; Filename: "{app}\启动小龙虾.bat"; WorkingDir: "{app}"; Tasks: desktopicon
Name: "{autodesktop}\小龙虾图形界面"; Filename: "{app}\小龙虾图形界面.bat"; WorkingDir: "{app}"; Tasks: desktopicon
Name: "{autodesktop}\打开小龙虾控制台"; Filename: "{app}\打开控制台.bat"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
; 可选：开机自启计划任务（当前用户登录时启动网关）
Filename: "{sys}\schtasks.exe"; Parameters: "/Create /TN ""XiaolongxiaGateway"" /TR ""\""{app}\启动小龙虾.bat\"" /SC ONLOGON /RL LIMITED /F"; Flags: runhidden waituntilterminated; Tasks: autostart
; 安装完成后可选立即首次配置
Filename: "{app}\首次配置.bat"; Description: "立即进行首次配置（填写模型 API Key，约 2 分钟）"; Flags: postinstall nowait skipifsilent shellexec unchecked
Filename: "{app}\小龙虾图形界面.bat"; Description: "打开小龙虾图形界面（自动启动网关+浏览器控制台）"; Flags: postinstall nowait skipifsilent shellexec unchecked

[UninstallRun]
Filename: "{sys}\schtasks.exe"; Parameters: "/Delete /TN ""XiaolongxiaGateway"" /F"; Flags: runhidden waituntilterminated; RunOnceId: "DelTask"

[UninstallDelete]
Type: filesandordirs; Name: "{app}\node"
Type: filesandordirs; Name: "{app}\openclaw-home"

[Code]
procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then
    SaveStringToFile(ExpandConstant('{app}\版本信息.txt'),
      '小龙虾一键安装版' + #13#10 +
      '安装包版本: v{#MyInstallerVersion}（新增小龙虾图形界面快捷方式）' + #13#10 +
      'OpenClaw 版本: {#MyAppVersion}（官方发行版，npm 全局式安装结构，官方更新器可识别）' + #13#10 +
      'Node 版本: v24.24.0 LTS（内置于 node 文件夹）' + #13#10 +
      '配置与数据目录: %USERPROFILE%\.openclaw（卸载不删除，数据保留）' + #13#10 +
      '作者: 韩晓寒 QQ:710013903' + #13#10, False);
end;
