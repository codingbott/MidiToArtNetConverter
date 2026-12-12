unit uc_klassen;

interface

uses
  System.Generics.Collections,
  SysUtils,
  artnet_headers,
  Messages,
  MMSystem,
  Midi,
  System.Classes,
  artnet;

const
  wmNeueTargets = wm_user + 112;
  maxUniverses = 8; // begrenzt wegen dem settingsdialog! ansonsten wäre hier 65536 div MaxDataLength möglich;
  maxChannels = MaxDataLength*maxUniverses;

type
  TArtNetSetting = record
    RemoteIp: String;
    Network, Subnet, Universe: Byte;

    function isUsed: boolean;
  end;

  TProjectArtNetSettings = array[1..maxUniverses] of TArtNetSetting;

{$M+}
type
  TMidiDevice = class;
  TMidiDeviceEvent = procedure (device: TMidiDevice; typ: TMidiEventType; channel, key, value: byte; dontQueue: boolean) of object;

  RArtnetTarget = record
    BoxAddr: T_Addr;

    Network,
    Subnet,
    Universe: byte;
    Name: String;

    OemId: word;
    manufacturer: word;
  end;
  RArtnetArtgetArray = array of RArtnetTarget;

  TArtnetTarget = class
  public
    BoxAddr: T_Addr;

    Network,
    Subnet,
    Universe: byte;
    Name: String;

    OemId: word;
    manufacturer: word;

    lastSeen: TDateTime;
    function Id: string;
    class function generateId(addr: T_Addr; Network, Subnet, universe: byte; name: string): String;
  end;

  TArtnetTargetList = class(TObjectList<TArtnetTarget>)
  private
  public
    function findTarget(Id: String): TArtnetTarget;
  end;

  TMidiEventTypes = (metNormal, metFaderEmulation, metTwoChannel);

  TEmulation = class
  public
    frameDelayCounter: integer;

    typ: TMidiEventType;
    MidiValue: byte;

    constructor Create(autoNoteOffAfterFrames: integer);
  end;

  TMidiEvent = class
  private
    fMidiChannel,
    fMidiKey: Byte;

    fDmxChannel,
    fDmxChannel2: Word;

    fTyp: TMidiEventType;

    fUniverse: Byte;

    fAutoNoteOff: boolean;
    fMidiEventType: TMidiEventTypes;

    fEventQueue: TQueue<TEmulation>;

    procedure setAutoNoteOff(const Value: boolean);
  published
    property Channel: Byte read fMidiChannel write fMidiChannel;
    property Typ: TMidiEventType read fTyp write fTyp;
    property Key: Byte read fMidiKey write fMidiKey;

    property DmxUniverse: Byte read fUniverse write fUniverse;
    property DmxChannel: Word read fDmxChannel write fDmxChannel;
    property DmxChannel2: Word read fDmxChannel2 write fDmxChannel2;

    property AutoNoteOff: boolean read fAutoNoteOff write setAutoNoteOff;
  public
    property MidiEventType: TMidiEventTypes read fMidiEventType write fMidiEventType;
    property EventQueue: TQueue<TEmulation> read fEventQueue;

    constructor Create();
    destructor Destroy(); override;
  end;

  TMidiEventListe = class(TObjectList<TMidiEvent>)
  private
  public
    function find(channel: Byte; key: Byte; typ: TMidiEventType): TMidiEvent;
  end;

  TMidiDevice = class
  private
    fEventListe: TMidiEventListe;
    flastEvent: TDateTime;
    fName: String;
    fSysEx: String;

    fIdOut: HMIDIIN;
    fIdIn: HMIDIOUT;
    fonMidiEvent: TMidiDeviceEvent;
    function getConnected: boolean;
    function getHighlight: boolean;
  published
    property Name: String read fName write fName;
    property SysEx: String read fSysEx write fSysEx;
  public
    property Connected: boolean read getConnected;

    property IdIn: HMIDIIN read fIdIn write fIdIn;
    property IdOut: HMIDIOUT read fIdOut write fIdOut;

    property onMidiEvent: TMidiDeviceEvent read fonMidiEvent write fonMidiEvent;
    property Highlight: boolean read getHighlight;
    property EventList: TMidiEventListe read fEventListe;

    constructor Create;

    procedure MidiIn(typ: TMidiEventType; channel, key, value: byte);

    destructor Destroy; override;
  end;

  TMidiDevicesList = class(TObjectlist<TMidiDevice>)
  private
  public
  end;

  TMidiArtnetProject = class
  private
    fLocalIp: String;

    fMidDevices: TMidiDevicesList;
  published
    property LocalIp: String read fLocalIp write fLocalIp;
  public
    ArtNetSetting: TProjectArtNetSettings;
    property MidiDevices: TMidiDevicesList read fMidDevices;

    constructor Create;
    destructor Destroy; override;
  end;

implementation

uses
  Windows,
  DateUtils;

{ TProjekt }

constructor TMidiArtnetProject.Create;
begin
  FillMemory(@ArtNetSetting, sizeof(ArtNetSetting), 0);
  fMidDevices:=TMidiDevicesList.Create(true);
end;

destructor TMidiArtnetProject.Destroy;
begin
  FreeAndNil(fMidDevices);
  inherited;
end;

{ TArtnetTargetListe }

function TArtnetTargetList.findTarget(Id: String): TArtnetTarget;
var
  i: integer;
begin
  result:=nil;
  for i:= 0 to Count - 1 do
    if items[i].Id=id then
    begin
      result:=items[i];
      break;
    end;
end;

{ TArtnetTarget }

class function TArtnetTarget.generateId(addr: T_Addr; Network, Subnet, universe: byte;
  name: string): String;
begin
  result:=format('%d%d%d%d%d%d%s%d%d',
    [addr.IP[1], addr.IP[2], addr.IP[3], addr.IP[4],
     addr.Port, Universe, Name, Network, Subnet]);
end;

function TArtnetTarget.Id: string;
begin
  result:=TArtnetTarget.generateId(BoxAddr, Network, Subnet, Universe, Name);
end;

{ TMidigeraet }

constructor TMidiDevice.Create;
begin
  fEventListe:=TMidiEventListe.Create(true);
  flastEvent:=-1;
  fIdOut:=-MaxInt;
  fIdIn:=-MaxInt;
end;

function TMidiDevice.getConnected: boolean;
begin
  result:=fIdIn>=0;
end;

procedure TMidiDevice.MidiIn(typ: TMidiEventType; channel, key, value: byte);
begin
  flastEvent:=now;
  if assigned(fonMidiEvent) then
    fonMidiEvent(self, typ, channel, key, value, false);
end;

destructor TMidiDevice.Destroy;
begin
  FreeAndNil(fEventListe);
  inherited;
end;

function TMidiDevice.getHighlight: boolean;
begin
  result:=now-(OneMillisecond*100)<flastEvent;
end;

{ TMidiEventListe }

function TMidiEventListe.find(channel, key: Byte; typ: TMidiEventType): TMidiEvent;
var
  i: integer;
  item: TMidiEvent;
begin
  result:=nil;
  for i:=0 to Count - 1 do
  begin
    item:=items[i];
    if (item.Key=key) and (item.Channel=channel) and ((item.Typ=typ) or ((item.Typ=etCC) and (typ=etCCOff)) or ((item.Typ=etNote) and (typ=etNoteOff))) then
    begin
      result:=item;
      break;
    end;
  end;
end;

{ TMidiEvent }

constructor TMidiEvent.Create;
begin
  fUniverse:=1;
  fAutoNoteOff:=false;
  fDmxChannel2:=word.MaxValue;

  fEventQueue:=TQueue<TEmulation>.Create();
end;

destructor TMidiEvent.Destroy;
begin
  FreeAndNil(fEventQueue);
  inherited;
end;

procedure TMidiEvent.setAutoNoteOff(const Value: boolean);
begin
  if not value then
    fEventQueue.Clear;
  fAutoNoteOff := Value;
end;

{ TEmulation }

constructor TEmulation.Create(autoNoteOffAfterFrames: integer);
begin
  frameDelayCounter:=autoNoteOffAfterFrames;
end;

{ TArtNetSetting }

function TArtNetSetting.isUsed: boolean;
begin
  result:=RemoteIp<>'';
end;

end.
