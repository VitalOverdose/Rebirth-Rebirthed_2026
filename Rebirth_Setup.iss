#define MyAppName "ReBirth RB-338"
#define MyAppVersion "2.0.1"
#define MyAppPublisher "Propellerhead Software"

[Setup]
AppId={{8F4A2D91-3C1E-4B7A-9E6D-1A2B3C4D5E6F}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName=C:\ReBirth RB-338
DisableDirPage=no
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=.
OutputBaseFilename=ReBirth_RB-338_Complete_Setup
SetupIconFile=Everything\rebirth.ico
Compression=lzma2/max
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin

[Files]
; Stage the 64-bit installer in temp so Inno can run it during install
Source: "Everything\ReBirth RB-338 2.0.1 Installer (64-bit).exe"; DestDir: "{tmp}"; Flags: deleteafterinstall

; Copy the two disc DAT files directly into the install directory
Source: "Everything\RB20FUL.DAT"; DestDir: "{app}"; Flags: ignoreversion
Source: "Everything\RB20UPD.DAT"; DestDir: "{app}"; Flags: ignoreversion

; Copy everything from REBIRTH-NOCD-main into the install directory
Source: "Everything\REBIRTH-NOCD-main\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Run]
; Run the 64-bit installer first before placing the No-CD files and shortcut
Filename: "{tmp}\ReBirth RB-338 2.0.1 Installer (64-bit).exe"; StatusMsg: "Running ReBirth RB-338 2.0.1 64-bit setup..."; Flags: waituntilterminated

[Icons]
; Create/overwrite the Start Menu shortcut pointing directly to rblaunch.bat with the ReBirth icon
Name: "{commonprograms}\{#MyAppName}\{#MyAppName}"; Filename: "{app}\rblaunch.bat"; WorkingDir: "{app}"; IconFilename: "{app}\rebirth.ico"
