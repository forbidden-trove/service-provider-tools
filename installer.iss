; Inno Setup 6 installer script for Official TFT Service Provider Tools
; Installs per-user under %LOCALAPPDATA%\Programs\TFT Service Provider Tools (no UAC needed)
; Supports silent auto-updates via /SILENT /CLOSEAPPLICATIONS /LAUNCHAPP=1

#ifndef MyAppVersion
  #define MyAppVersion "1.0.2"
#endif

#define MyAppName "TFT Service Provider Tools"
#define MyAppPublisher "The Forbidden Trove"
#define MyAppURL "https://github.com/forbidden-trove/service-provider-tools"
#define MyAppExeName "TFT-Service-Provider-Tools.exe"

[Setup]
; Keep AppId stable across v1.0.0 -> v1.0.1+ so auto-updates upgrade cleanly in place
AppId={{4A7C9E12-8B35-4D66-A219-7F3E5D80C4B1}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} v{#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
PrivilegesRequired=lowest
DisableProgramGroupPage=yes
LicenseFile=LICENSE
OutputDir=dist
OutputBaseFilename=TFT-Service-Provider-Tools-Setup-v{#MyAppVersion}
SetupIconFile=assets\app_icon.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2/ultra64
SolidCompression=yes
LZMAUseSeparateProcess=yes
WizardStyle=modern
CloseApplications=force
CloseApplicationsFilter=TFT-Service-Provider-Tools.exe,Service-Provider-Tools.exe
RestartApplications=no
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: checkablealone

[InstallDelete]
; Clean up legacy v1.0.0 binary and shortcuts when upgrading seamlessly to v1.0.1+
Type: files; Name: "{app}\Service-Provider-Tools.exe"
Type: files; Name: "{autodesktop}\Service Provider Tools.lnk"
Type: files; Name: "{autoprograms}\Service Provider Tools.lnk"

[Files]
Source: "dist\TFT-Service-Provider-Tools\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
; Interactive install: offer "Launch TFT Service Provider Tools" checkbox on finish
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
; Silent auto-updater mode: relaunch automatically when /LAUNCHAPP=1 is passed
Filename: "{app}\{#MyAppExeName}"; Flags: nowait skipifnotsilent; Check: ShouldRelaunchAfterSilentUpdate

[Code]
function ShouldRelaunchAfterSilentUpdate: Boolean;
begin
  Result := ExpandConstant('{param:LAUNCHAPP|0}') = '1';
end;
