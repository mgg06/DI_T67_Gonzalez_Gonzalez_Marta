[Setup]
AppId={{486324B1-AB0D-4893-9A72-C6D3450FB083}
AppName=GymFit Manager
AppVersion=1.0.0
AppPublisher=Marta González González
DefaultDirName={autopf}\GymFit Manager
DefaultGroupName=GymFit Manager
DisableDirPage=no
DisableProgramGroupPage=yes
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
LicenseFile=licencia.txt
SetupIconFile=gymfit.ico
UninstallDisplayIcon={app}\GymFit-Manager.exe
OutputDir=..\target\instalador
OutputBaseFilename=GymFit-Manager-Setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Files]
Source: "..\target\windows\GymFit-Manager.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\target\windows\GymFit-Manager.jar"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\target\windows\runtime\*"; DestDir: "{app}\runtime"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "licencia.txt"; DestDir: "{app}"; Flags: ignoreversion

[Tasks]
Name: "escritorio"; Description: "Crear un acceso directo en el escritorio"; Flags: unchecked

[Icons]
Name: "{group}\GymFit Manager"; Filename: "{app}\GymFit-Manager.exe"; WorkingDir: "{app}"
Name: "{autodesktop}\GymFit Manager"; Filename: "{app}\GymFit-Manager.exe"; WorkingDir: "{app}"; Tasks: escritorio

[Run]
Filename: "{app}\GymFit-Manager.exe"; Description: "Abrir GymFit Manager"; Flags: nowait postinstall skipifsilent runasoriginaluser
