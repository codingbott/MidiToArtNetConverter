unit uc_macconfig;

interface

type
  TMacConfig = class
  strict private
    constructor Create;
  private
    fDmxFrameRate: cardinal;
    fArtnetRefreshTimeoutMilliseconds: cardinal;
    fAutoNoteOffFrameWait: cardinal;

    fMinimumFrameRepeat: cardinal;
    fNoCommandQueue: boolean;
  public
    property DmxFrameRate: cardinal read fDmxFrameRate;
    property AutoNoteOffFrameWait: cardinal read fAutoNoteOffFrameWait;
    property ArtnetRefreshTimeoutMilliseconds: cardinal read fArtnetRefreshTimeoutMilliseconds;

    property MinimumFrameRepeat: cardinal read fMinimumFrameRepeat;
    property NoCommandQueue: boolean read fNoCommandQueue;

    class function gibConfig(): TMacConfig;
  end;

implementation

uses
  IniFiles,
  SysUtils;

{ TBomacConfig }

var
  macConfig: TMacConfig;

constructor TMacConfig.Create;
var
  fileName: String;
begin
  fDmxFrameRate:=44;
  fArtnetRefreshTimeoutMilliseconds:=2000;
  fAutoNoteOffFrameWait:=2;
  fMinimumFrameRepeat:=3;
  fNoCommandQueue:=false;

  fileName:=ChangeFileExt(paramstr(0), '.ini');
  if FileExists(filename) then
    with TIniFile.Create(fileName) do
    try
      fDmxFrameRate:=ReadInteger('system', 'DmxFrameRate', fDmxFrameRate);
      fArtnetRefreshTimeoutMilliseconds:=ReadInteger('system', 'ArtnetRefreshTimeoutMilliseconds', fArtnetRefreshTimeoutMilliseconds);
      fAutoNoteOffFrameWait:=ReadInteger('system', 'AutoNoteOffFrameWait', fAutoNoteOffFrameWait);

      fMinimumFrameRepeat:=ReadInteger('system', 'MinimumFrameRepeat', fMinimumFrameRepeat);
      fNoCommandQueue:=ReadBool('system', 'NoCommandQueue', fNoCommandQueue);
    finally
      Free;
    end;
end;

class function TMacConfig.gibConfig: TMacConfig;
begin
  if not assigned(macConfig) then
    macConfig:=TMacConfig.Create;
  result:=macConfig;
end;

initialization

  macConfig:=nil;

finalization

  if assigned(macConfig) then
    FreeAndNil(macConfig);

end.
