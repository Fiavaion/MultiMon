; MultiMon Windows installer (Inno Setup 6.3 or later).
;
; Built by scripts\publish-release.ps1, which publishes the app and then runs:
;   ISCC /DAppVersion=<Version> /DAppFileVersion=<FileVersion> /DKitDir=<dist\MultiMon-<Version>-win-x64> /O<dist> scripts\MultiMon.iss
;
; Installs the Control app and the docs. The stress harness stays in the zip kit only.
; FFmpeg is NOT bundled (see README: it is needed only for "Convert to HAP").

#ifndef AppVersion
  #error AppVersion is not defined. Build the installer through scripts\publish-release.ps1.
#endif
#ifndef AppFileVersion
  #error AppFileVersion is not defined. Build the installer through scripts\publish-release.ps1.
#endif
#ifndef KitDir
  #error KitDir is not defined. Build the installer through scripts\publish-release.ps1.
#endif

[Setup]
; AppId identifies the product for upgrades and uninstall. Never change it.
AppId={{3FE7EC9C-3A2D-4C4F-8A45-821CB5E6E179}
AppName=MultiMon
AppVersion={#AppVersion}
AppVerName=MultiMon {#AppVersion}
AppPublisher=Fiavaion
AppPublisherURL=https://github.com/Fiavaion/MultiMon
AppSupportURL=https://github.com/Fiavaion/MultiMon/issues
AppUpdatesURL=https://github.com/Fiavaion/MultiMon/releases
AppCopyright=Copyright (C) 2026 Fiavaion. Licensed under EUPL-1.2.
VersionInfoVersion={#AppFileVersion}

; Per-user install by default (no UAC prompt); the first dialog offers "all users" instead.
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
DefaultDirName={autopf}\MultiMon
DisableProgramGroupPage=yes

; 64-bit Windows 10 version 1809 or later (REQUIREMENTS.md).
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763

LicenseFile={#KitDir}\LICENSE
SetupIconFile=..\MultiMon.Control\Assets\MultiMon.ico
UninstallDisplayIcon={app}\MultiMon.Control.exe
UninstallDisplayName=MultiMon
WizardStyle=modern

Compression=lzma2/max
SolidCompression=yes
OutputBaseFilename=MultiMon-{#AppVersion}-win-x64-setup

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#KitDir}\App\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs
Source: "{#KitDir}\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#KitDir}\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#KitDir}\CHANGELOG.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#KitDir}\REQUIREMENTS.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#KitDir}\THIRD-PARTY-NOTICES.md"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\MultiMon"; Filename: "{app}\MultiMon.Control.exe"
Name: "{autodesktop}\MultiMon"; Filename: "{app}\MultiMon.Control.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\MultiMon.Control.exe"; Description: "{cm:LaunchProgram,MultiMon}"; Flags: nowait postinstall skipifsilent
