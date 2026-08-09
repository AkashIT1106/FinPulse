; Inno Setup Script for FinPulse Pro SciLab Desktop Application
; Compile with Inno Setup Compiler (ISCC) to generate FinPulse_Pro_Setup.exe

[Setup]
AppName=FinPulse Pro
AppVersion=4.0
AppPublisher=FinPulse Intelligence
DefaultDirName={autopf}\FinPulse Pro
DefaultGroupName=FinPulse Pro
OutputBaseFilename=FinPulse_Pro_Setup
Compression=lzma
SolidCompression=yes
PrivilegesRequired=lowest

[Files]
Source: "c:\Users\AKASH\OneDrive\Desktop\SciLab\business_recommendation_app.sce"; DestDir: "{app}"; Flags: ignoreversion
Source: "c:\Users\AKASH\OneDrive\Desktop\SciLab\FinPulse_Pro.vbs"; DestDir: "{app}"; Flags: ignoreversion
Source: "c:\Users\AKASH\OneDrive\Desktop\SciLab\FinPulse_Pro.bat"; DestDir: "{app}"; Flags: ignoreversion
Source: "c:\Users\AKASH\OneDrive\Desktop\SciLab\README.md"; DestDir: "{app}"; Flags: isreadsme

[Icons]
Name: "{group}\FinPulse Pro"; Filename: "wscript.exe"; Parameters: """{app}\FinPulse_Pro.vbs"""
Name: "{autodesktop}\FinPulse Pro"; Filename: "wscript.exe"; Parameters: """{app}\FinPulse_Pro.vbs"""

[Run]
Filename: "wscript.exe"; Parameters: """{app}\FinPulse_Pro.vbs"""; Description: "Launch FinPulse Pro"; Flags: postinstall nowait skipifsilent
