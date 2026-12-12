unit midi;

interface

uses
  Windows,
  MMSystem,
  Classes;

type
  DWORD_PTR = pointer;
  UINT = cardinal;

  TMidiEventType = (etNote, etCC, etUnknown, etNoteOff, etCCOff);

  TMidi = class
  private
    fHandle: THandle;
    fOutHandle: THandle;
    procedure DestroyOutHandle;
  public
    constructor Create(handle: THandle);
    destructor Destroy; override;

    procedure MidiInGeraeteErmitteln(sl: TStrings);
    procedure MidiOutGeraeteErmitteln(sl: TStrings);

    function ConnectMidiOut(Name: String): HMIDIOUT;
    procedure SendSysEx(mo: HMIDIOUT; stream: TMemoryStream); overload;
    procedure SendSysEx(name: string; stream: string); overload;

    function ConnectMidiIn(Name: String): HMIDIIN;
    procedure Disconnect(i: HMIDIIN);
  end;

implementation

uses
  SysUtils,
  u_helper;

{ TMidi }

function TMidi.ConnectMidiOut(Name: String): HMIDIOUT;
var
  sl: TStringList;
  id: integer;

  mo: HMIDIOUT;
  r: MMRESULT;
begin
  sl:=TStringList.Create;
  try
    MidiOutGeraeteErmitteln(sl);
    id:=sl.IndexOf(Name);
  finally
    FreeAndNil(sl);
  end;

  if id>=0 then
  begin
    DestroyOutHandle();
    fOutHandle:=CreateEvent(nil, true, true, nil);

    r:=midiOutOpen(@mo, id, fOutHandle, 0, CALLBACK_EVENT);
    if r<>MMSYSERR_NOERROR then
      raise Exception.Create('MMSYSERR_ERROR midiOutOpen $'+IntToHex(r, 8));
  end;

  result:=mo;
end;

constructor TMidi.Create(handle: THandle);
begin
  fHandle:=handle;
  fOutHandle:=INFINITE;
end;

procedure TMidi.SendSysEx(Name: String; stream: string);
var
  mo: HMIDIOUT;
  m: TMemoryStream;
begin
  m:=TMemoryStream.Create;
  try
    StrToSysExStream(stream, m);
    mo:=ConnectMidiOut(Name);
    midiOutReset(mo);
    try
      SendSysEx(mo, m);
    finally
      midiOutClose(mo);
    end;
  finally
    m.free;
  end;
end;

procedure TMidi.SendSysEx(mo: HMIDIOUT; stream: TMemoryStream);
var
  lSysExHeader: TMidiHdr;
  r: MMRESULT;
begin
  FillMemory(@lSysExHeader, sizeof(lSysExHeader), 0);
  Stream.Position := 0;
  lSysExHeader.dwBufferLength := Stream.Size;
  lSysExHeader.dwBytesRecorded:= Stream.Size;

  lSysExHeader.lpData := Stream.Memory;
  lSysExHeader.dwFlags := 0;

	r := midiOutPrepareHeader(mo, @lSysExHeader, SizeOf(TMidiHdr));
  if r<>MMSYSERR_NOERROR then
    raise Exception.Create('MMSYSERR_ERROR midiOutPrepareHeader $'+IntToHex(r, 8));

  ResetEvent(fOutHandle);
  r := midiOutLongMsg(mo, @lSysExHeader, SizeOf(TMidiHdr));
  if r<>MMSYSERR_NOERROR then
    raise Exception.Create('MMSYSERR_ERROR midiOutLongMsg $'+IntToHex(r, 8));

  WaitForSingleObject(fOutHandle, INFINITE);

	r := midiOutUnprepareHeader(mo, @lSysExHeader, SizeOf(TMidiHdr));
  if r<>MMSYSERR_NOERROR then
    raise Exception.Create('MMSYSERR_ERROR midiOutUnprepareHeader $'+IntToHex(r, 8));
end;

function TMidi.ConnectMidiIn(name: String): HMIDIIN;
var
  mi: HMIDIIN;
  r: MMRESULT;

  idResult: integer;
  id: word;
  sl: TStringList;
begin
  id:=0;
  sl:=TStringList.Create;
  try
    MidiInGeraeteErmitteln(sl);
    idResult:=sl.IndexOf(name);
    if idResult=-1 then
      raise Exception.Create('Device "'+name+'" not found.');
    id:=idResult and $ffff;
  finally
    sl.Free;
  end;

  r:=midiInOpen(@mi, id, fHandle, 0, CALLBACK_WINDOW);
  if r<>MMSYSERR_NOERROR then
    raise Exception.Create('MMSYSERR_ERROR midiInOpen $'+IntToHex(r, 8));

  r:=midiInStart(mi);
  if r<>MMSYSERR_NOERROR then
    raise Exception.Create('MMSYSERR_ERROR midiInStart $'+IntToHex(r, 8));

  result:=mi;
end;

destructor TMidi.Destroy;
begin
  DestroyOutHandle();
  inherited;
end;

procedure TMidi.DestroyOutHandle();
begin
  if fOutHandle<>INFINITE then
  begin
     CloseHandle(fOutHandle);
     fOutHandle:=INFINITE;
  end;
end;

procedure TMidi.Disconnect(i: HMIDIIN);
begin
  midiInStop(i);
  midiInReset(i);
  midiInClose(i);
end;

procedure TMidi.MidiInGeraeteErmitteln(sl: TStrings);
var
  i: integer;
  m: MIDIINCAPS;
  r: MMRESULT;
begin
  sl.clear;
  for i:= 0 to midiInGetNumDevs()- 1 do
  begin
    r:=midiInGetDevCaps(i, @m, sizeof(m));
    if r<>MMSYSERR_NOERROR then
      raise Exception.Create('MMSYSERR_ERROR midiInGetDevCaps');

    sl.Add(m.szPname);
  end;
end;

procedure TMidi.MidiOutGeraeteErmitteln(sl: TStrings);
var
  i: integer;
  m: MIDIOUTCAPS;
  r: MMRESULT;
begin
  sl.clear;
  for i:= 0 to midiOutGetNumDevs()- 1 do
  begin
    r:=midiOutGetDevCaps(i, @m, sizeof(m));
    if r<>MMSYSERR_NOERROR then
      raise Exception.Create('MMSYSERR_ERROR midiInGetDevCaps');

    sl.Add(m.szPname);
  end;
end;

end.
