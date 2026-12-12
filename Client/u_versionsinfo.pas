unit u_versionsinfo;

interface

type
  tFileVersion = record
    hauptversion,
    nebenversion,
    ausgabe,
    build : word;
  end;

var
  rFileversion : tFileVersion;
  str_fileversion : string;

implementation

uses
  forms,
  windows,
  sysutils;

var
  versionHandle,
  versionSize : DWord;
  pVersionInfo : pointer;
  itemLen : UInt;
  FixedFileInfo : PVSFixedFileInfo;

initialization

begin
  versionSize := GetFileVersionInfoSize(PChar(application.exename), versionHandle);
  getMem(pVersionInfo, versionSize);
  try
    if versionSize>0 then
      if GetFileVersionInfo(PChar(application.exename), versionHandle, versionSize, pVersionInfo) then
        if VerQueryValue(pVersionInfo, '\', pointer(FixedFileInfo), itemLen) then
        with rFileVersion do
        begin
          hauptversion:=FixedFileInfo.dwFileVersionMS shr 16;
          nebenversion:=FixedFileInfo.dwFileVersionMS and $ffff;
          ausgabe:=FixedFileInfo.dwFileVersionLS shr 16;
          build:=FixedFileInfo.dwFileVersionLS and $ffff;
          str_fileversion:=format('%d.%d.%d.%d',[hauptversion,nebenversion,ausgabe,build]);
        end;
  finally
    freemem(pVersionInfo);
  end;
end;


end.

