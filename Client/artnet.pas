unit artnet;

interface

uses
  SysUtils,
  ArtNet_Headers,
  IdBaseComponent,
  IdComponent,
  IdUDPBase,
  IdSocketHandle,
  IdUDPServer,
  IdGlobal,
  IdStackConsts,
  IdStack;

type
  TArtnetPollEvent = procedure (pollPaket: T_ArtPoll) of object;
  TArtnetPollReplyEvent = procedure (pollReplyPaket: T_ArtPollReply) of object;

  TDmxUniversum = array[1..MaxDataLength] of byte;

  TArtnet = class
  private
    fSequenz: byte;
    fUdpServer: TIdUDPServer;

    fonPollReply: TArtnetPollReplyEvent;
    fonPoll: TArtnetPollEvent;

    procedure IdUDPServer1UDPRead(AThread: TIdUDPListenerThread; const AData: TIdBytes; ABinding: TIdSocketHandle);
  public
    constructor Create(bindung: String);
    destructor Destroy; override;

    procedure SendDmx(target: string; network, subnet, universum: byte; dmx: TDmxUniversum);
    procedure SendTimeCode(target: string; frames, seconds, minutes, hours: byte; typ: TimeCodeType);
    procedure PollNodex(target: string);

    class function IpNetAvailible(highestPart: Byte): boolean;

    property onPoll: TArtnetPollEvent read fonPoll write fonPoll;
    property onPollReply: TArtnetPollReplyEvent read fonPollReply write fonPollReply;
  end;

implementation

uses
  Classes,
  Math,
  Windows;

{ TArtnet }

constructor TArtnet.Create(bindung: String);
begin
  fUdpServer:=TIdUDPServer.Create(nil);
  if bindung<>'' then
    with fUdpServer.Bindings.Add() do
    begin
      IP:=bindung;
      Port:=DefaultPort;
    end
  else
    fUdpServer.DefaultPort:=DefaultPort;

  fUdpServer.ReuseSocket:=rsTrue;
  fUdpServer.BroadcastEnabled:=true;
  fUdpServer.OnUDPRead:=IdUDPServer1UDPRead;

  fUdpServer.Active:=true;
end;

destructor TArtnet.Destroy;
begin
  FreeAndNil(fUdpServer);
  inherited;
end;

procedure TArtnet.IdUDPServer1UDPRead(AThread: TIdUDPListenerThread; const AData: TIdBytes; ABinding: TIdSocketHandle);
var
  paketZeiger: P_ArtBasicPacket absolute Adata;

  pollPaketZeiger: P_ArtPoll absolute Adata;
  pollPaket: T_ArtPoll;

  pollReplyPaketZeiger: P_ArtPollReply absolute Adata;
  pollReplyPaket: T_ArtPollReply;
begin
  if Length(AData)>=sizeof(T_ArtBasicPacket) then
  begin
    if paketZeiger^.ID=artnetheader then
    begin
      case paketZeiger^.OpCode of
        {OpPoll} $2000: begin
          if assigned(fonPoll) then
          begin
            ZeroMemory(@pollPaket, sizeof(pollPaket));
            CopyMemory(@pollPaket, AData, min(length(AData), sizeof(pollReplyPaket)));
            fonPoll(pollPaket);
          end;
        end;
        {OpPollReply} $2100: begin
          if assigned(fonPollReply) then
          begin
            ZeroMemory(@pollReplyPaket, sizeof(pollReplyPaket));
            CopyMemory(@pollReplyPaket, AData, min(length(AData), sizeof(pollReplyPaket)));
            fonPollReply(pollReplyPaket);
          end;
        end;
      end;
    end;
  end;
end;

class function TArtnet.IpNetAvailible(highestPart: Byte): boolean;
var
  s: TStringlist;
  i: integer;
  d: DWORD;
  err: boolean;
begin
  result:=false;
  s:=TStringlist.Create;
  try
    TIdStack.IncUsage();
    with gstack do
    try
      AddLocalAddressesToList(s);

      for i:=0 to s.Count-1 do
        if IsIP(s[i]) then
        begin
          d:=IPv4ToDWord(s[i], err);
          if not err and ((d shr 24)=highestPart) then
          begin
            result:=true;
            break;
          end;
        end;
    finally
      TIdStack.DecUsage;
    end;
  finally
    s.Free;
  end;
end;

procedure TArtnet.PollNodex(target: string);
var
  p: T_ArtPoll;
  buf: TIdBytes;
begin
  ZeroMemory(@p, sizeof(p));
  CopyMemory(@p.ID, @artnetheader, sizeof(p.ID));
  p.OpCode:=OpPoll;
  p.Version:=ProtocolVersion;
  buf:=RawToBytes(p, sizeof(p));
  fUdpServer.SendBuffer(target, DefaultPort, buf);
end;

procedure TArtnet.SendDmx(target: string; network, subnet, universum: byte; dmx: TDmxUniversum);
var
  p: T_ArtDmx;
  buf: TIdBytes;
begin
  ZeroMemory(@p, sizeof(p));
  CopyMemory(@p.ID, @artnetheader, sizeof(p.ID));
  p.OpCode:=OpOutput;
  p.Version:=ProtocolVersion;

  fSequenz:=fSequenz+1;
  if fSequenz=0 then
    fSequenz:=1;

  p.Sequence:=fSequenz;
  p.Physical:=0;
  p.Net:=network;
  p.SubUni:=(subnet shl 4) or universum;

  p.Length:=Swap(MaxDataLength);
  CopyMemory(@p.Data, @dmx, sizeof(dmx));

  buf:=RawToBytes(p, sizeof(p));
  fUdpServer.SendBuffer(target, DefaultPort, buf);
end;

procedure TArtnet.SendTimeCode(target: string; frames, seconds, minutes, hours: byte; typ: TimeCodeType);
var
  p: T_ArtTimeCode;
  buf: TIdBytes;
begin
  ZeroMemory(@p, sizeof(p));
  CopyMemory(@p.ID, @artnetheader, sizeof(p.ID));
  p.OpCode:=OpTimeCode;
  p.Version:=ProtocolVersion;

  p.frames:=frames;
  p.seconds:=seconds;
  p.minutes:=minutes;
  p.hours:=hours;
  p.typ:=ord(typ);

  buf:=RawToBytes(p, sizeof(p));
  fUdpServer.SendBuffer(target, DefaultPort, buf);
end;

end.
