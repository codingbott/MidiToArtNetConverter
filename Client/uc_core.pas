unit uc_core;

interface

uses
  Messages,
  Windows,
  ArtNet,
  uc_klassen;

const
  idSendFrameTimer: UINT = 33;

type
  TOnFrameSend = procedure (id: word; frame: TDmxUniversum) of Object;
  TOnFrameTick = procedure of Object;

  TDmxUniversumMerker = record
    NeedSend: boolean;
    LastSend: cardinal;
    Universe: TDmxUniversum;
  end;

  TDmxGalaxy = array[1..maxUniverses] of TDmxUniversumMerker;

  TUniverseAndChannel = record
    Universe,
    Channel: Word;
  end;

  // Klasse welche bestimmt ob ein Frame gesendet werden muss und wann.
  TDmxUniverseHandler = class
  private
    fArtnetRefreshTimeoutMilliseconds,
    fFramesIntervalMilliseconds: Cardinal;
    fMsgHandlerHWND: HWND;

    fGalaxy: TDmxGalaxy;

    fOnFrameSend: TOnFrameSend;

    fSendEnable: boolean;
    fOnFrameTick: TOnFrameTick;

    fMinimumFrameRepeatCounter,
    fMinimumFrameRepeat: integer;

    procedure SetSendEnable(const Value: boolean);
    procedure WndMethod(var Msg: TMessage);
    procedure SendCurrentFrame();

    function ChannelToUniverseAndChannel(channel: integer): TUniverseAndChannel;
  public
    property SendEnable: boolean read fSendEnable write SetSendEnable;
    property OnFrameSend: TOnFrameSend read fOnFrameSend write fOnFrameSend;
    property OnFrameTick: TOnFrameTick read fOnFrameTick write fOnFrameTick;

    procedure setChannel(channel: Word; value: Byte);
    function getChannel(channel: Word): Byte;

    constructor Create(framesPerSecond, artnetRefreshTimeoutMilliseconds, minimumFrameRepeat: cardinal);
    destructor Destroy; override;
  end;

  TMidiToArtNetCore = class
  private
    fDmxHandler: TDmxUniverseHandler;
  public
    class function getInstance: TMidiToArtNetCore;

    constructor Create;
    destructor Destroy; override;

    property DmxHandler: TDmxUniverseHandler read fDmxHandler;
  end;

implementation

uses
  Vcl.Consts,
  System.Classes,
  System.SysUtils,
  uc_macconfig,
  artnet_headers;

var
  coreInstanz : TMidiToArtNetCore;

{ TMidiToArtNetCore }

constructor TMidiToArtNetCore.Create;
begin
  fDmxHandler:=TDmxUniverseHandler.Create(
    TMacConfig.gibConfig().DmxFrameRate,
    TMacConfig.gibConfig().ArtnetRefreshTimeoutMilliseconds,
    TMacConfig.gibConfig().MinimumFrameRepeat);
end;

destructor TMidiToArtNetCore.Destroy;
begin
  FreeAndNil(fDmxHandler);
  inherited;
end;

class function TMidiToArtNetCore.getInstance: TMidiToArtNetCore;
begin
  if not assigned(coreInstanz) then
    coreInstanz:=TMidiToArtNetCore.Create;
  result:=coreInstanz;
end;

{ TDmxHandler }

function TDmxUniverseHandler.ChannelToUniverseAndChannel(
  channel: integer): TUniverseAndChannel;
begin
  result.Universe:=((channel-1) div MaxDataLength)+1;
  result.Channel:=(channel-1) and (MaxDataLength-1)+1;
end;

constructor TDmxUniverseHandler.Create(framesPerSecond, artnetRefreshTimeoutMilliseconds, minimumFrameRepeat: cardinal);
begin
  fArtnetRefreshTimeoutMilliseconds:=artnetRefreshTimeoutMilliseconds;
  fFramesIntervalMilliseconds:= (1 * 1000) div framesPerSecond;
  fMinimumFrameRepeat:=minimumFrameRepeat;
  fMinimumFrameRepeatCounter:=fMinimumFrameRepeat;
  fSendEnable:=false;
  fMsgHandlerHWND := AllocateHWnd(WndMethod);
//  ZeroMemory(@fGalaxy, sizeof(fGalaxy));
end;

destructor TDmxUniverseHandler.Destroy;
begin
  DeallocateHWnd(fMsgHandlerHWND);
  inherited;
end;

function TDmxUniverseHandler.getChannel(channel: Word): Byte;
var
  uc: TUniverseAndChannel;
begin
  uc:=ChannelToUniverseAndChannel(channel);
  result:=fGalaxy[uc.Universe].Universe[uc.Channel];
end;

procedure TDmxUniverseHandler.SendCurrentFrame;
var
  send: boolean;
  i: integer;
begin
  for i:=Low(fGalaxy) to High(fGalaxy) do
  begin
    inc(fGalaxy[i].LastSend);

    // Spätenstens alle 2 Sekunden ein Paket senden.
    send:=fGalaxy[i].NeedSend or (fFramesIntervalMilliseconds*fGalaxy[i].LastSend>fArtnetRefreshTimeoutMilliseconds);

    if not send and (fMinimumFrameRepeatCounter>0) then
      dec(fMinimumFrameRepeatCounter);

    if send then
      fMinimumFrameRepeatCounter:=fMinimumFrameRepeat;

    if (send or (fMinimumFrameRepeatCounter>0)) and assigned(fOnFrameSend) then
    begin
      fGalaxy[i].NeedSend:=false;
      OnFrameSend(i, fGalaxy[i].Universe);
      fGalaxy[i].LastSend:=0;
    end;

    if assigned(fOnFrameTick) then
      fOnFrameTick();
  end;
end;

procedure TDmxUniverseHandler.setChannel(channel: word; value: byte);
var
  uc: TUniverseAndChannel;
begin
  uc:=ChannelToUniverseAndChannel(channel);

  fGalaxy[uc.Universe].NeedSend:=fGalaxy[uc.Universe].NeedSend or (fGalaxy[uc.Universe].Universe[uc.Channel]<>value);
  fGalaxy[uc.Universe].Universe[uc.Channel]:=value;
end;

procedure TDmxUniverseHandler.SetSendEnable(const Value: boolean);
begin
  fSendEnable := Value;

  if Value then
  begin
    if SetTimer(fMsgHandlerHWND, idSendFrameTimer, fFramesIntervalMilliseconds, nil)=0 then
      raise EOutOfResources.Create(SNoTimers);
  end else begin
    KillTimer(fMsgHandlerHWND, idSendFrameTimer);
  end;
end;

procedure TDmxUniverseHandler.WndMethod(var Msg: TMessage);
begin
  case msg.Msg of
    WM_TIMER:
    begin
      try
        SendCurrentFrame();
      except
        on e: Exception do
          begin
            SendEnable:=false;
            raise;
          end;
      end;
    end
    else
      Msg.Result := DefWindowProc(fMsgHandlerHWND, Msg.Msg, Msg.wParam, Msg.lParam);
  end;
end;

initialization

finalization

  if Assigned(coreInstanz) then
    FreeAndNil(coreInstanz);


end.
