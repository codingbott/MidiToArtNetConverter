unit uf_main;

interface

uses
  Windows,
  Messages,
  SysUtils,
  Variants,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls,
  ComCtrls,
  MMSystem,
  artnet_headers,
  artnet,
  uusb,
  midi,
  uc_klassen,
  uf_DlgProject,
  Menus,
  VirtualTrees,
  ActnList,
  ExtCtrls,
  ImgList,
  uc_core,
  System.Actions,
  System.SyncObjs,
  System.UITypes,
  System.Contnrs, 
  Vcl.Grids;

const
  wm_SelectNode = wm_user+3933;

type
  TFrmMainWindow = class(TForm)
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    New1: TMenuItem;
    Open1: TMenuItem;
    Save1: TMenuItem;
    Saveas1: TMenuItem;
    N1: TMenuItem;
    Quit1: TMenuItem;
    MidiDevices1: TMenuItem;
    Add1: TMenuItem;
    Delete1: TMenuItem;
    Help1: TMenuItem;
    Manua1: TMenuItem;
    N2: TMenuItem;
    About1: TMenuItem;
    StatusBar1: TStatusBar;
    ActionList1: TActionList;
    actProjectNew: TAction;
    actProjectOpen: TAction;
    actProjectSave: TAction;
    actProjectSaveAs: TAction;
    actQuit: TAction;
    actMidiDeviceDelete: TAction;
    actMidiDeviceAdd: TAction;
    actHelpManual: TAction;
    actHelpAbout: TAction;
    actMidiEventLearn: TAction;
    PopupMenu1: TPopupMenu;
    Add2: TMenuItem;
    Delete2: TMenuItem;
    Learn1: TMenuItem;
    Learn2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    actMidiEventDelete: TAction;
    N5: TMenuItem;
    DeleteEvent1: TMenuItem;
    N6: TMenuItem;
    DeleteEvent2: TMenuItem;
    actMidiDeviceModify: TAction;
    actProjectEdit: TAction;
    timerArtNetPoll: TTimer;
    ilBaum: TImageList;
    SaveDialog1: TSaveDialog;
    Modifydevice1: TMenuItem;
    actMidiEventEdit: TAction;
    OpenDialog1: TOpenDialog;
    actMidiDeviceConnect: TAction;
    actMidiDeviceConnect1: TMenuItem;
    N7: TMenuItem;
    actMidiDeviceSendSysEx: TAction;
    SendSysEx1: TMenuItem;
    N8: TMenuItem;
    actProjectEdit1: TMenuItem;
    Project1: TMenuItem;
    Modifyproject1: TMenuItem;
    timUiRefresh: TTimer;
    DeleteEvent3: TMenuItem;
    EditEvent1: TMenuItem;
    vstProjekt: TVirtualStringTree;
    Modifydevice2: TMenuItem;
    DmxGrid: TStringGrid;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    procedure FormCreate(Sender: TObject);
    procedure actMidiDeviceAddExecute(Sender: TObject);
    procedure actProjectNewExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure timerArtNetPollTimer(Sender: TObject);
    procedure actProjectEditExecute(Sender: TObject);
    procedure vstProjektDblClick(Sender: TObject);
    procedure vstProjektGetImageIndex(Sender: TBaseVirtualTree;
      Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
      var Ghosted: Boolean; var ImageIndex: Integer);
    procedure vstProjektCompareNodes(Sender: TBaseVirtualTree; Node1,
      Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
    procedure actProjectSaveExecute(Sender: TObject);
    procedure actProjectSaveAsExecute(Sender: TObject);
    procedure actProjectOpenExecute(Sender: TObject);
    procedure actMidiEventDeleteExecute(Sender: TObject);
    procedure actMidiDeviceDeleteExecute(Sender: TObject);
    procedure actMidiDeviceModifyExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure actQuitExecute(Sender: TObject);
    procedure actMidiDeviceConnectExecute(Sender: TObject);
    procedure actMidiDeviceSendSysExExecute(Sender: TObject);
    procedure actHelpAboutExecute(Sender: TObject);
    procedure timUiRefreshTimer(Sender: TObject);
    procedure vstProjektGetText(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Column: TColumnIndex; TextType: TVSTTextType; var CellText: string);
    procedure actMidiEventEditExecute(Sender: TObject);
    procedure actMidiEventLearnExecute(Sender: TObject);
    procedure DmxGridSelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
  private
    bForceClose: boolean;

    // Dateiname des geladen Projekts
    fFilename: String;
    fProject: TMidiArtnetProject;
    fProjectHashLoaded: string;

    fCore: TMidiToArtNetCore;

    fUsbNotifier: TUsbNotifier;
    fArtnet: TArtnet;
    fMidi: TMidi;

    fMidiDevices: TStringList;

    fArtnetTargets: TArtnetTargetList;

    fProjectDialog: TfrmDlgProject;

    procedure windowsDeviceChangeEvent(Sender: TObject; const DeviceName: String; const broadcast_devint: DEV_BROADCAST_DEVICEINTERFACE);
    procedure ArtnetPollReplay(pollReplyPaket: T_ArtPollReply);
    procedure QueryMidiDevices;
    function getNewProjectDialog(owner: TComponent): TfrmDlgProject;
    function connectMidiDevice(g: TMidiDevice): boolean;
    procedure MidiEvent(device: TMidiDevice; typ: TMidiEventType; channel, key, MidiValue: byte; dontQueue: boolean);
    procedure LearnEvents(device: TMidiDevice; channel: Byte; key: Byte; typ: TMidiEventType);
    procedure bringToUi(fProject: TMidiArtnetProject);
    procedure DeleteCurrentProject;
    procedure DeleteMidiDevice(device: TMidiDevice);
    procedure DeleteEvent(event: TMidiEvent);
    procedure searchTreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode;
      Data: Pointer; var Abort: Boolean);
    function midiDeviceAdd(g: TMidiDevice): PVirtualNode;
    function FindObjectInTree(obj: TObject): PVirtualNode;
    function SaveCurrentProject: boolean;
    procedure NewMidiDevice(aName: String);
    procedure RemoveMidiDevice(aName: String);
    procedure InitMidiDevice(g: TMidiDevice);
    procedure invalidateDevices;

    procedure WMEndSession(var Msg: TWMEndSession); message WM_ENDSESSION;
    procedure WMQueryEndSession(var Msg: TMessage); message WM_QUERYENDSESSION;
    procedure newTargetsFoundMessage(var msg: TMessage); message wmNeueTargets;
    procedure wmSelectNode(var Message: TMessage); message wm_SelectNode;
    procedure MMMIMDATA(var Message: TMessage); message MM_MIM_DATA;

    function ErzeugeMidiGeraeteListe: TStringList;

    procedure OnFrameSend(Id: word; frame: TDmxUniversum);
    procedure onFrameTick();
    procedure handleAutoNoteOff;
    procedure ShowDmx();
    procedure ShowValueInGrid(DmxChannel: word; wert: byte);
    procedure LadeProjekt(datei: String);
    function searchHighestFreeDmxSlot: integer;
    procedure BindArtNet(LocalIp: String);
    function IsDmxInUse(const Dmx: integer): boolean;
    procedure ErzeugeTargetListe(var liste: RArtnetArtgetArray);
    function searchFreeDmxSlot: integer;
    { Private-Deklarationen }

  public
    { Public-Deklarationen }
  end;

var
  FrmMainWindow: TFrmMainWindow;
  cs: TCriticalSection;

implementation

uses
  uf_DlgMidiDevice,
  DateUtils,
  Math,
  StrUtils,
  uc_xml,
  uf_DlgAbout,
  System.Types,
  uf_DlgMidiEvent,
  uc_macconfig,
  uc_hasher,
  uc_helpers;

const
  StrApplicationName = 'Midi to Art-Net converter';

{$R *.dfm}

procedure TFrmMainWindow.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if bForceClose then
  begin
    CanClose:=true;
    exit;
  end;

  CanClose:=MessageDlg('Really close application?', mtConfirmation, [mbYes, mbNo], 0)=mryes;
  if CanClose then
    SaveCurrentProject();
end;

procedure TFrmMainWindow.FormCreate(Sender: TObject);
begin
  bForceClose:=false;
  fcore:=TMidiToArtNetCore.getInstance();
  fcore.DmxHandler.OnFrameSend:=OnFrameSend;
  fcore.DmxHandler.OnFrameTick:=OnFrameTick;

  fFilename:='';
  vstProjekt.NodeDataSize:=sizeof(TObject);
  fArtnetTargets:=TArtnetTargetList.Create(true);

  BindArtNet('');

  fMidiDevices:=TStringList.Create;

  // Noti an
  fUsbNotifier:=TUsbNotifier.Create;
  fUsbNotifier.OnUsbRemoval:=windowsDeviceChangeEvent;
  fUsbNotifier.OnUsbArrival:=windowsDeviceChangeEvent;

  // Midi an
  fMidi:=TMidi.Create(self.Handle);
  QueryMidiDevices();

  timerArtNetPoll.Enabled:=true;

  if (ParamStr(1)<>'') and FileExists(ParamStr(1)) then
    LadeProjekt(ParamStr(1));

  PageControl1.ActivePageIndex:=0;
  DmxGrid.RowCount:=maxChannels div DmxGrid.ColCount;
end;

procedure TFrmMainWindow.LadeProjekt(datei: String);
begin
  fFilename:=datei;
  with TLoadProject.Create(datei) do
  try
    fProject:=Load();
    fProjectHashLoaded:=THasher.HashMd5(Xml());
  finally
    Free();
  end;
  bringToUi(fProject);
  BindArtNet(fProject.LocalIp);
end;

procedure TFrmMainWindow.BindArtNet(LocalIp: String);
begin
  if assigned(fArtnet) then
    FreeAndNil(fArtnet);

  fArtnet:=TArtnet.Create(LocalIp);
  fArtnet.onPollReply:=ArtnetPollReplay;
end;

procedure TFrmMainWindow.QueryMidiDevices;
var
  alteListe: TStringlist;
  i: integer;
begin
  alteListe:=TStringlist.Create;
  try
    alteListe.Assign(fMidiDevices);
    fMidi.MidiInGeraeteErmitteln(fMidiDevices);
    for i:=0 to fMidiDevices.Count - 1 do
      if alteListe.IndexOf(fMidiDevices[i])=-1 then
        NewMidiDevice(fMidiDevices[i]);

    for i:=0 to alteListe.Count - 1 do
      if fMidiDevices.IndexOf(alteListe[i])=-1 then
        RemoveMidiDevice(alteListe[i]);
  finally
    alteListe.Free;
  end;
end;

procedure TFrmMainWindow.MMMIMDATA(var Message: TMessage);
var
  typ: TMidiEventType;
  w: cardinal;
  i: integer;
  d: TMidiDevice;
begin
  for i:= 0 to fProject.MidiDevices.Count-1 do
  begin
    d:=fProject.MidiDevices[i];
    if d.IdIn=HMIDIIN(Message.WParam) then
    begin
      w:=cardinal(Message.lParam);
      case (w and $F0) of
        $80: typ:=etNoteOff;
        $90: typ:=etNote;
        $B0: typ:=etCC;
        else
          typ:=etUnknown;
      end;
      d.MidiIn(typ, w and $f, w shr 8 and $FF, w shr 16 and $ff);
    end;
  end;
end;

procedure TFrmMainWindow.RemoveMidiDevice(aName: String);
var
  i: integer;
begin
  if Assigned(fProject) then
    for i:=0 to fProject.MidiDevices.Count - 1 do
      with fProject.MidiDevices[i] do
        if Name=aName then
        begin
          IdIn:=-1;
          IdOut:=-1;
        end;
  invalidateDevices();
end;

procedure TFrmMainWindow.NewMidiDevice(aName: String);
var
  i: integer;
begin
  if Assigned(fProject) then
    for i:=0 to fProject.MidiDevices.Count - 1 do
      with fProject.MidiDevices[i] do
        if Name=aName then
        begin
          InitMidiDevice(fProject.MidiDevices[i]);
        end;
  invalidateDevices();
end;

procedure TFrmMainWindow.FormDestroy(Sender: TObject);
begin
  fCore.DmxHandler.SendEnable:=false;

  timerArtNetPoll.Enabled:=false;
  timUiRefresh.Enabled:=false;
  DeleteCurrentProject();
  FreeAndNil(fMidi);
  FreeAndNil(fUsbNotifier);
  FreeAndNil(fArtnet);
  FreeAndNil(fMidiDevices);
  FreeAndNil(fArtnetTargets);
end;

procedure TFrmMainWindow.DeleteCurrentProject();
var
  i: integer;
begin
  fCore.DmxHandler.SendEnable:=false;
  if not assigned(fProject) then
    exit;

  vstProjekt.BeginUpdate;
  try
    vstProjekt.Clear;
  finally
    vstProjekt.EndUpdate;
  end;
  for i:=fProject.MidiDevices.Count-1 downto 0 do
  begin
    DeleteMidiDevice(fProject.MidiDevices[i]);
    fProject.MidiDevices.Delete(i);
  end;
  FreeAndNil(fProject);

  fFilename:='';
  fProjectHashLoaded:='';
end;

procedure TFrmMainWindow.DeleteMidiDevice(device: TMidiDevice);
var
  i: integer;
  p: PVirtualNode;
begin
  if device.Connected then
    fMidi.Disconnect(device.IdIn);

  for i:=device.EventList.count-1 downto 0 do
  begin
    DeleteEvent(device.EventList[i]);
    device.EventList.Delete(i);
  end;

  p:=FindObjectInTree(device);
  if assigned(p) then
    vstProjekt.DeleteNode(p);
end;

procedure TFrmMainWindow.DmxGridSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
var
  x: word;
begin
  x:=arow*DmxGrid.ColCount+ACol+1;
  StatusBar1.SimpleText:='DMX-Channel: '+TDmxConverter.DmxToString(x);
end;

function TFrmMainWindow.FindObjectInTree(obj: TObject): PVirtualNode;
begin
  result:=nil;
  if Assigned(vstProjekt) and Assigned(vstProjekt.GetFirst()) and not (tsIterating in vstProjekt.TreeStates) then
    result:=vstProjekt.IterateSubtree(vstProjekt.GetFirst(), searchTreeNode, obj);
end;

procedure TFrmMainWindow.searchTreeNode(Sender: TBaseVirtualTree; Node: PVirtualNode; Data: Pointer; var Abort: Boolean);
var
  obj: TObject;
begin
  obj:=TObject(sender.GetNodeData(node)^);
  Abort:=assigned(obj) and (obj=data);
end;

procedure TFrmMainWindow.DeleteEvent(event: TMidiEvent);
var
  e: PVirtualNode;
begin
  // Output entfernen
  fCore.DmxHandler.setChannel(event.DmxChannel, 0);

  e:=FindObjectInTree(event);
  if assigned(e) then
    vstProjekt.DeleteNode(e);
end;

procedure TFrmMainWindow.newTargetsFoundMessage(var msg: TMessage);
begin
end;

procedure TFrmMainWindow.OnFrameSend(Id: word; frame: TDmxUniversum);
begin
  if assigned(fProject) and assigned(fArtnet) and (fProject.ArtNetSetting[id].isUsed) then
    fArtnet.SendDmx(fProject.ArtNetSetting[id].RemoteIp, fProject.ArtNetSetting[id].Network, fProject.ArtNetSetting[id].Subnet, fProject.ArtNetSetting[id].Universe, frame);
end;

procedure TFrmMainWindow.onFrameTick;
begin
  if assigned(fProject) then
    handleAutoNoteOff();
end;

procedure TFrmMainWindow.handleAutoNoteOff();
var
  device: TMidiDevice;
  event: TMidiEvent;

  eventEmu: TEmulation;
begin
  for device in fProject.MidiDevices do
    for event in device.EventList do
      if event.AutoNoteOff and (event.EventQueue.Count>0) then
      begin
        eventEmu:=event.EventQueue.Peek();
        dec(eventEmu.frameDelayCounter);
        if eventEmu.frameDelayCounter<=0 then
        begin
          eventEmu:=event.EventQueue.Dequeue();
          try
            device.onMidiEvent(device, eventEmu.typ, event.Channel, event.Key, eventEmu.MidiValue, true);
          finally
            FreeAndNil(eventEmu);
          end;
        end;
      end;
end;

procedure TFrmMainWindow.timerArtNetPollTimer(Sender: TObject);
var
  i: integer;
  bFreshList: boolean;
begin
  timerArtNetPoll.Interval:=10000;

  bFreshList:=false;
  for i:=fArtnetTargets.count-1 downto 0 do
  begin
    if not WithinPastSeconds(now, fArtnetTargets[i].lastSeen, 20) then
    begin
      fArtnetTargets.Delete(i);
      bFreshList:=true;
    end;
  end;
  if bFreshList then
    SendMessage(self.Handle, wmNeueTargets, 0, 0);

  if assigned(fArtnet) then
    fArtnet.PollNodex('255.255.255.255');
end;

procedure TFrmMainWindow.timUiRefreshTimer(Sender: TObject);
begin
  invalidateDevices();
end;

procedure TFrmMainWindow.invalidateDevices();
var
  p: PVirtualNode;
begin
  p:=vstProjekt.GetFirstChild(
    vstProjekt.GetFirst()
  );
  vstProjekt.BeginUpdate;
  try
    while assigned(p) do
    begin
      vstProjekt.InvalidateNode(p);
      p:=vstProjekt.GetNextSibling(p);
    end;
  finally
    vstProjekt.EndUpdate;
  end;
end;

procedure TFrmMainWindow.vstProjektCompareNodes(Sender: TBaseVirtualTree; Node1,
  Node2: PVirtualNode; Column: TColumnIndex; var Result: Integer);
var
  obj1, obj2: TObject;
  e1, e2: TMidiEvent;
begin
  obj1:=TObject(sender.GetNodeData(node1)^);
  obj2:=TObject(sender.GetNodeData(node2)^);

  if (obj1 is TMidiDevice) and (obj2 is TMidiDevice) then
  begin
    result:=CompareStr(TMidiDevice(obj1).Name, TMidiDevice(obj2).Name);
    exit;
  end;

  if (obj1 is TMidiEvent) and (obj2 is TMidiEvent) then
  begin
    e1:=TMidiEvent(obj1);
    e2:=TMidiEvent(obj2);
    result:=CompareValue(e1.DmxChannel, e2.DmxChannel);
    if result=0 then
      result:=CompareValue(ord(e1.Typ), ord(e2.Typ));
    if result=0 then
      result:=CompareValue(e1.Channel, e2.Channel);
    if result=0 then
      result:=CompareValue(e1.Key, e2.key);
    exit;
  end;
end;

procedure TFrmMainWindow.vstProjektDblClick(Sender: TObject);
var
  obj: TObject;
begin
  if not assigned(vstProjekt.FocusedNode) then
    exit;
  
  obj:=TObject(vstProjekt.GetNodeData(vstProjekt.FocusedNode)^);
  if assigned(obj) then
  begin
    if obj is TMidiArtnetProject then
      actProjectEdit.Execute;
    if obj is TMidiDevice then
      actMidiDeviceModify.Execute;
    if obj is TMidiEvent then
      actMidiEventEdit.Execute;
  end;
end;

procedure TFrmMainWindow.vstProjektGetImageIndex(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Kind: TVTImageKind; Column: TColumnIndex;
  var Ghosted: Boolean; var ImageIndex: Integer);
var
  obj: TObject;
begin
  obj:=TObject(sender.GetNodeData(node)^);
  if obj is TMidiDevice then
    with obj as TMidiDevice do
    begin
      if not ghosted and (Column=0) and (kind in [ikNormal, ikSelected]) then
        ImageIndex:=ord(Connected);
      if not ghosted and (Column=0) and (kind in [ikOverlay]) then
        ImageIndex:=ord(Highlight)+16;        
    end;
end;

procedure TFrmMainWindow.vstProjektGetText(Sender: TBaseVirtualTree;
  Node: PVirtualNode; Column: TColumnIndex; TextType: TVSTTextType;
  var CellText: string);
var
  obj: TObject;
  b: byte;
begin
  obj:=TObject(sender.GetNodeData(node)^);
  if obj is TMidiArtnetProject then
    with obj as TMidiArtnetProject do
    begin
      case Column of
        0: celltext:='Project';
      end;
    end;

  if obj is TMidiDevice then
    with obj as TMidiDevice do
    begin
      case Column of
        0: celltext:=Name;
      end;
    end;

  if obj is TMidiEvent then
    with obj as TMidiEvent do
    begin
      case Column of
        0: case Typ of
             etNote: celltext:='Note';
             etCC: celltext:='ControlChange';
           end;
        1: celltext:=format('%d', [Channel]);
        2: celltext:=format('%d', [Key]);
        3: begin
          celltext:=TDmxConverter.DmxToString(DmxChannel);
          if MidiEventType=metTwoChannel then
            celltext:=celltext+', '+TDmxConverter.DmxToString(DmxChannel2);
        end;
        4: begin
          b:=fCore.DmxHandler.getChannel(DmxChannel);
          celltext:=format('%d (%.1f%%)', [b, (b/255*100)]);
          if MidiEventType=metTwoChannel then
          begin
            b:=fCore.DmxHandler.getChannel(DmxChannel2);
            celltext:=celltext+format(', %d (%.1f%%)', [b, (b/255*100)]);
          end;
        end;
        5: if AutoNoteOff then
           celltext:='Auto off' else celltext:='';
        6: case MidiEventType of
             metNormal: celltext:='';
             metFaderEmulation: celltext:='Fader emulation';
             metTwoChannel: celltext:='Two channel mode';
           end;
      end;
    end;
end;

procedure TFrmMainWindow.ArtnetPollReplay(pollReplyPaket: T_ArtPollReply);
var
  j: integer;
  t: TArtnetTarget;
  bFreshList: boolean;
  typ: byte;
begin
  bFreshList:=false;
  for j:=pollReplyPaket.NumPorts downto 0 do
  begin
    // $80 = dmx output
    typ:=pollReplyPaket.PortTypes[j];
    // Output / dmx und art-net
    if (typ and $80=$80) and ( (typ and $1f) in [0,5]) then
    begin
      t:=fArtnetTargets.findTarget(
        TArtnetTarget.generateId(
          pollReplyPaket.BoxAddr,
          pollReplyPaket.NetSwitch,
          pollReplyPaket.SubSwitch,
          pollReplyPaket.Swout[j],
          trim(string(pollReplyPaket.LongName))
        )
      );

      if not assigned(t) then
      begin
        t:=TArtnetTarget.Create;
        t.BoxAddr:=pollReplyPaket.BoxAddr;
        t.Network:=pollReplyPaket.NetSwitch;
        t.Subnet:=pollReplyPaket.SubSwitch;
        t.Universe:=pollReplyPaket.Swout[j];
        t.Name:=trim(string(pollReplyPaket.LongName));

        t.OemId:=(pollReplyPaket.Oem) or (pollReplyPaket.OemH shl $8);
        t.manufacturer:=pollReplyPaket.EstaMan;

        fArtnetTargets.Add(t);
        bFreshList:=true;
      end;
      t.lastSeen:=now;
    end;
  end;

  if bFreshList then
    SendMessage(self.Handle, wmNeueTargets, 0, 0);
end;

procedure TFrmMainWindow.actHelpAboutExecute(Sender: TObject);
begin
  with TfrmAbout.Create(self) do
  try
    ShowModal;
  finally
    Free;
  end;
end;

procedure TFrmMainWindow.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
var
  obj: TObject;
  sl: TStringList;
begin
  obj:=nil;
  with vstProjekt do
    if assigned(FocusedNode) then
      obj:=TObject(GetNodeData(FocusedNode)^);

  actProjectSave.Enabled:=assigned(fProject);
  actProjectSaveAs.Enabled:=assigned(fProject);

  actProjectEdit.Enabled:=Assigned(fProject);

  sl:=ErzeugeMidiGeraeteListe();
  try
    actMidiDeviceAdd.Enabled:=assigned(fProject) and (sl.count>0);
  finally
    sl.Free;
  end;
  actMidiDeviceModify.Enabled:=Assigned(obj) and (obj is TMidiDevice);
  actMidiDeviceDelete.Enabled:=Assigned(obj) and (obj is TMidiDevice);
  actMidiDeviceConnect.Enabled:=Assigned(obj) and (obj is TMidiDevice) and not TMidiDevice(obj).Connected;
  actMidiDeviceSendSysEx.Enabled:=Assigned(obj) and (obj is TMidiDevice) and (TMidiDevice(obj).SysEx<>'');

  actMidiEventLearn.Enabled:=assigned(fProject) and (fProject.MidiDevices.count>0);
  actMidiEventEdit.Enabled:=Assigned(obj) and (obj is TMidiEvent);
  actMidiEventDelete.Enabled:=Assigned(obj) and (obj is TMidiEvent);
end;

function TFrmMainWindow.ErzeugeMidiGeraeteListe(): TStringList;
var
  i,
  j: integer;
begin
  result:=TStringList.Create;
  if not assigned(fProject) then
    exit;

  result.Assign(fMidiDevices);
  for i:=0 to fProject.MidiDevices.Count - 1 do
  begin
    j:=result.IndexOf(fProject.MidiDevices[i].Name);
    if j>=0 then
      result.Delete(j);
  end;
end;

procedure TFrmMainWindow.ErzeugeTargetListe(var liste: RArtnetArtgetArray);
var
  i: integer;
begin
  SetLength(liste, fArtnetTargets.Count);

  for i:=Low(liste) to High(liste) do
  begin
    liste[i].BoxAddr:=fArtnetTargets[i].BoxAddr;
    liste[i].Network:=fArtnetTargets[i].Network;
    liste[i].Subnet:=fArtnetTargets[i].Subnet;
    liste[i].Universe:=fArtnetTargets[i].Universe;
    liste[i].Name:=fArtnetTargets[i].Name;
    liste[i].OemId:=fArtnetTargets[i].OemId;
    liste[i].manufacturer:=fArtnetTargets[i].manufacturer;
  end;
end;

procedure TFrmMainWindow.actMidiDeviceAddExecute(Sender: TObject);
var
  g: TMidiDevice;
  sl: TStringList;
begin
  with TfrmDlgMidiDevice.Create(self) do
  try
    sl:=ErzeugeMidiGeraeteListe();
    try
      cbo_midi_device.Items.Assign(sl);
    finally
      FreeAndNil(sl);
    end;

    if ShowModal=mrOk then
    begin
      g:=TMidiDevice.Create;
      g.Name:=cbo_midi_device.Text;
      g.SysEx:=mmoSysEx.Text;
      midiDeviceAdd(g);
    end;
  finally
    Free();
  end;
end;

procedure TFrmMainWindow.actMidiDeviceConnectExecute(Sender: TObject);
var
  g: TMidiDevice;
begin
  with vstProjekt do
    g:=TMidiDevice(GetNodeData(FocusedNode)^);

  if assigned(g) then
    connectMidiDevice(g);
end;

procedure TFrmMainWindow.actMidiDeviceDeleteExecute(Sender: TObject);
var
  obj: TObject;
begin
  with vstProjekt do
    if assigned(FocusedNode) then
    begin
      obj:=TObject(GetNodeData(FocusedNode)^);
      if assigned(obj) and (obj is TMidiDevice)then
      begin
        DeleteMidiDevice(obj as TMidiDevice);
        fProject.MidiDevices.Remove(obj as TMidiDevice);
      end;
    end;
  ShowDmx();
end;

procedure TFrmMainWindow.actMidiDeviceModifyExecute(Sender: TObject);
var
  g: TMidiDevice;
  s: string;
begin
  with vstProjekt do
    g:=TMidiDevice(GetNodeData(FocusedNode)^);

  with TfrmDlgMidiDevice.Create(self) do
  try
    cbo_midi_device.Items.Assign(fMidiDevices);
    if fMidiDevices.IndexOf(g.Name)>=0 then
    begin
      cbo_midi_device.ItemIndex:=cbo_midi_device.Items.IndexOf(g.Name)
    end else begin
      cbo_midi_device.ItemIndex:=cbo_midi_device.items.Add(g.Name);
    end;
    
    cbo_midi_device.Enabled:=false;
    mmoSysEx.Text:=g.SysEx;
    if ShowModal=mrOk then
    begin
      s:=trim(
        ReplaceStr(
          ReplaceStr(mmoSysEx.Text, #13, ''), #10, ''
        )
      );
      g.SysEx:=s;

      if (fMidiDevices.IndexOf(g.Name)>=0) and (s<>'') then
        fMidi.SendSysEx(g.Name, s);
    end;
  finally
    Free();
  end;
end;

procedure TFrmMainWindow.actMidiDeviceSendSysExExecute(Sender: TObject);
var
  g: TMidiDevice;
begin
  with vstProjekt do
    g:=TMidiDevice(GetNodeData(FocusedNode)^);

  if assigned(g) then
    if g.SysEx<>'' then
      fMidi.SendSysEx(g.Name, g.SysEx);
end;

function TFrmMainWindow.midiDeviceAdd(g: TMidiDevice): PVirtualNode;
begin
  g.onMidiEvent:=MidiEvent;
  if fProject.MidiDevices.IndexOf(g)=-1 then
    fProject.MidiDevices.Add(g);
  result:=vstProjekt.AddChild(vstProjekt.GetFirst(), g);
  vstProjekt.ScrollIntoView(result, false);
  InitMidiDevice(g);
end;

procedure TFrmMainWindow.InitMidiDevice(g: TMidiDevice);
begin
  if connectMidiDevice(g) and (g.SysEx<>'') then
    fMidi.SendSysEx(g.Name, g.SysEx);
end;

function TFrmMainWindow.connectMidiDevice(g: TMidiDevice): boolean;
begin
  try
    g.IdIn:=fMidi.ConnectMidiIn(g.Name);
    result:=true;
  except
    on e: Exception do
    begin
      StatusBar1.SimpleText:='can''t connect to '+g.Name+' '+e.Message;
      result:=false;
    end;
  end;
end;

procedure TFrmMainWindow.actMidiEventDeleteExecute(Sender: TObject);
var
  obj: TObject;
  dev: TMidiDevice;
begin
  with vstProjekt do
    if assigned(FocusedNode) then
    begin
      obj:=TObject(GetNodeData(FocusedNode)^);
      if assigned(obj) and (obj is TMidiEvent)then
      begin
        dev:=TMidiDevice(GetNodeData(FocusedNode.Parent)^);
        DeleteEvent(obj as TMidiEvent);
        dev.EventList.Remove(obj as TMidiEvent);
      end;
    end;
  ShowDmx();
end;

function TFrmMainWindow.IsDmxInUse(const Dmx: integer): boolean;
var
  obj: TObject;
  event, event2: TMidiEvent;
  device: TMidiDevice;
begin
  result:=false;
  with vstProjekt do
    if assigned(FocusedNode) then
    begin
      obj:=TObject(GetNodeData(FocusedNode)^);
      if assigned(obj) and (obj is TMidiEvent) then
      begin
        event:=obj as TMidiEvent;

        for device in fProject.MidiDevices do
        begin
          for event2 in device.EventList do
          begin
            // das zu bearbeitende nicht prüfen
            if event2=event then
              Continue;

            result:=(dmx=event2.DmxChannel) or ((event2.MidiEventType=metTwoChannel) and (dmx=event2.DmxChannel2));

            if result then
              break;
          end;
          if result then
            break;
        end;
      end;
    end;
end;

procedure TFrmMainWindow.actMidiEventEditExecute(Sender: TObject);
var
  obj: TObject;
  event: TMidiEvent;
begin
  with vstProjekt do
    if assigned(FocusedNode) then
    begin
      obj:=TObject(GetNodeData(FocusedNode)^);
      if assigned(obj) and (obj is TMidiEvent) then
        with TfrmDlgMidiEvent.Create(self) do
        try
          onIsChannelInUseCheck:=IsDmxInUse;
          onFindFreeDmxChannelFunction:=searchHighestFreeDmxSlot;

          event:=obj as TMidiEvent;
          MidiEventType:=event.MidiEventType;
          cbAutoNoteOff.Checked:=event.AutoNoteOff;
          DmxChannel:=event.DmxChannel;
          DmxChannel2:=event.DmxChannel2;

          if ShowModal()=mrOk then
          begin
            event.DmxChannel:=DmxChannel;
            event.DmxChannel2:=DmxChannel2;

            event.AutoNoteOff:=cbAutoNoteOff.Checked;
            event.MidiEventType:=MidiEventType;
          end;
        finally
          Free();
        end;
    end;
end;

procedure TFrmMainWindow.actMidiEventLearnExecute(Sender: TObject);
begin
  // Nichts, aber die Methode muss bleiben, sonst lernt er nicht.
end;

procedure TFrmMainWindow.actProjectEditExecute(Sender: TObject);
begin
  fProjectDialog:=getNewProjectDialog(self);
  with fProjectDialog do
  try
    Load(fProject);
    if ShowModal=mrok then
    begin
      Save(fProject);
      BindArtNet(fProject.LocalIp);
      fCore.DmxHandler.SendEnable:=true;
    end;
  finally
    FreeAndNil(fProjectDialog);
  end;
end;

// Returns saves
function TFrmMainWindow.SaveCurrentProject(): boolean;
var
  hash: String;
begin
  result:=false;
  if Assigned(fProject) then
    with TSaveProject.Create(fProject) do
    try
      hash:=THasher.HashMd5(save());
      if (fProjectHashLoaded<>hash) and (MessageDlg('Save current project?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)  then
      begin
        actProjectSave.Execute();
        result:=true;
      end;
    finally
      Free();
    end;
end;

procedure TFrmMainWindow.actProjectNewExecute(Sender: TObject);
begin
  SaveCurrentProject();
  
  fProjectDialog:=getNewProjectDialog(self);
  with fProjectDialog do
  try
    edtTargetIpDropDown(edtTargetIp1);
    if edtTargetIp1.Items.Count>0 then
    begin
      edtTargetIp1.ItemIndex:=edtTargetIp1.Items.Count-1;
      edtTargetIpSelect(edtTargetIp1);
    end;

    if ShowModal=mrok then
    begin
      DeleteCurrentProject();

      fProject:=TMidiArtnetProject.Create();
      Save(fProject);
      BindArtNet(fProject.LocalIp);
      bringToUi(fProject);
    end;
  finally
    FreeAndNil(fProjectDialog);
  end;
end;

procedure TFrmMainWindow.actProjectOpenExecute(Sender: TObject);
begin
  SaveCurrentProject();

  if OpenDialog1.Execute() then
  begin
    DeleteCurrentProject();
    LadeProjekt(OpenDialog1.FileName);
  end;
end;

procedure TFrmMainWindow.bringToUi(fProject: TMidiArtnetProject);
var
  d: PVirtualNode;
  i, j: integer;
  e: TMidiEvent;
begin
  vstProjekt.AddChild(nil, fProject);
  for i:=0 to fProject.MidiDevices.Count - 1 do
  begin
    d:=midiDeviceAdd(fProject.MidiDevices[i]);
    for j:=0 to fProject.MidiDevices[i].EventList.Count - 1 do
    begin
      e:=fProject.MidiDevices[i].EventList[j];
      vstProjekt.AddChild(d, e);
    end;
  end;
  fCore.DmxHandler.SendEnable:=true;
  ShowDmx();
  vstProjekt.FullExpand();
end;

procedure TFrmMainWindow.actProjectSaveAsExecute(Sender: TObject);
begin
  if SaveDialog1.Execute() then
    fFilename:=SaveDialog1.FileName
  else
    exit;
  actProjectSave.Execute();
end;

procedure TFrmMainWindow.actProjectSaveExecute(Sender: TObject);
begin
  if fFilename='' then
  begin
    actProjectSaveAs.Execute();
    exit;
  end;
  with TSaveProject.Create(fProject) do
  try
    Save(fFilename);
    fProjectHashLoaded:=THasher.HashMd5(Save());
  finally
    Free;
  end;
end;

procedure TFrmMainWindow.actQuitExecute(Sender: TObject);
begin
  Close;
end;

function TFrmMainWindow.getNewProjectDialog(owner: TComponent): TfrmDlgProject;
begin
  result:=TfrmDlgProject.Create(self);
  result.onGetTargetCallback:=ErzeugeTargetListe;
end;

procedure TFrmMainWindow.windowsDeviceChangeEvent(Sender: TObject; const DeviceName: String; const broadcast_devint: DEV_BROADCAST_DEVICEINTERFACE);
begin
  QueryMidiDevices();
end;

procedure TFrmMainWindow.WMEndSession(var Msg: TWMEndSession);
begin
  if Msg.EndSession then
  begin
    //Windows is shutting down -- Closing'
    bForceClose := True;

    // Save etc here
  end;
  inherited; // let the inherited message handler respond
end;

procedure TFrmMainWindow.WMQueryEndSession(var Msg: TMessage);
begin
  bForceClose := True;
  Msg.Result := 1; // 1 for Signal that it is OK to shut down
  inherited;
end;

procedure TFrmMainWindow.wmSelectNode(var Message: TMessage);
var
  noteNode: PVirtualNode;
begin
  vstProjekt.ClearSelection;
  noteNode:=PVirtualNode(Message.WParam);
  vstProjekt.Selected[noteNode] := true;
  vstProjekt.ScrollIntoView(noteNode, false);
end;

procedure TFrmMainWindow.ShowDmx;
var
  d: TMidiDevice;
  e: TMidiEvent;
  i: integer;
begin
  for i:=0 to DmxGrid.ColCount do
    DmxGrid.Cols[i].Clear;

  for d in fProject.MidiDevices do
    for e in d.EventList do
    begin
      ShowValueInGrid(e.DmxChannel, fCore.DmxHandler.getChannel(e.DmxChannel));
      if e.MidiEventType=metTwoChannel then
        ShowValueInGrid(e.DmxChannel2, fCore.DmxHandler.getChannel(e.DmxChannel2));
    end;
end;

procedure TFrmMainWindow.ShowValueInGrid(DmxChannel: word; wert: byte);
begin
  DmxGrid.Cells[(DmxChannel-1) mod DmxGrid.ColCount, (DmxChannel-1) div DmxGrid.ColCount]:=format('%.0f', [(wert/255*100)]);
end;

function TFrmMainWindow.searchHighestFreeDmxSlot: integer;
var
  d: TMidiDevice;
  e: TMidiEvent;

  foundMaxChannel: integer;
begin
  foundMaxChannel:=0;

  for d in fProject.MidiDevices do
  begin
    for e in d.EventList do
    begin
      foundMaxChannel:=Max(e.DmxChannel, foundMaxChannel);
      if (e.MidiEventType=metTwoChannel) then
        foundMaxChannel:=Max(e.DmxChannel2, foundMaxChannel);
    end;
  end;

  inc(foundMaxChannel);
  if foundMaxChannel>maxChannels then
    result:=searchFreeDmxSlot()
  else
    result:=foundMaxChannel;
end;

function TFrmMainWindow.searchFreeDmxSlot: integer;
var
  foundFreeSlot: boolean;
  i: integer;
  d: TMidiDevice;
  e: TMidiEvent;
begin
  foundFreeSlot:=False;
  // Dmx-Kanal 1
  i:=1;
  while (i<=maxChannels) do
  begin
    foundFreeSlot:=false;
    for d in fProject.MidiDevices do
    begin
      for e in d.EventList do
      begin
        if (e.DmxChannel=i) or ((e.MidiEventType=metTwoChannel) and (e.DmxChannel2=i)) then
        begin
          foundFreeSlot:=true;
          break;
        end;
      end;
      if foundFreeSlot then
        break;
    end;

    if not foundFreeSlot then
      break;
    inc(i);
  end;

  if foundFreeSlot then
    raise Exception.Create('No free dmx slot found.');

  result:=i;
end;

procedure TFrmMainWindow.LearnEvents(device: TMidiDevice; channel: Byte; key: Byte; typ: TMidiEventType);

  function AddToTree(device: TMidiDevice; noteobj: TMidiEvent): PVirtualNode;
  var
    deviceNode: PVirtualNode;
  begin
    deviceNode:=FindObjectInTree(device);
    result:=vstProjekt.AddChild(deviceNode, noteObj);
  end;

var
  noteObj: TMidiEvent;
  noteNode: PVirtualNode;
begin
  noteNode:=nil;
  noteObj:=device.EventList.find(channel, key, typ);
  if not assigned(noteObj) then
  begin
    noteObj := TMidiEvent.Create;
    noteObj.Channel := channel;
    noteObj.Typ := typ;
    noteObj.Key := key;
    noteObj.DmxChannel := searchHighestFreeDmxSlot();
    device.EventList.add(noteObj);
    noteNode:=AddToTree(device, noteobj);
  end else begin
    noteNode:=FindObjectInTree(noteObj);
  end;
  if assigned(noteNode) then
    PostMessage(self.Handle, wm_SelectNode, integer(noteNode), 0);
end;

procedure TFrmMainWindow.MidiEvent(device: TMidiDevice; typ: TMidiEventType; channel, key, MidiValue: byte; dontQueue: boolean);

  procedure UpdateChannel(DmxChannel: word; DmxValue: integer);
  begin
    if DmxValue<0 then
      DmxValue:=0;
    if DmxValue>255 then
      DmxValue:=255;

    fCore.DmxHandler.setChannel(DmxChannel, DmxValue);
    ShowValueInGrid(DmxChannel, DmxValue);
  end;

var
  objMidiEvent: TMidiEvent;
  displayText: string;
  i,
  ModifiyValue,
  DmxValue,
  DmxValue2: integer;
  node: PVirtualNode;
  emu: TEmulation;
  cancel: boolean;
begin
  if not (typ in [etNote, etNoteOff, etCC, etCCOff]) then
    exit;

  case typ of
    etNote: displayText:='note';
    etNoteOff, etCCOff: displayText:='note off';
    etCC: displayText:='CC';
  end;
  StatusBar1.SimpleText:=format('Midi-event from %s - %s on channel %d with key %d and value %d',
    [device.Name, displayText, channel, key, MidiValue]);

  if actMidiEventLearn.Checked and (typ in [etNote, etCC]) then
    LearnEvents(device, channel, key, typ);

  // gerät suchen
  for i:=0 to fProject.MidiDevices.Count - 1 do
  begin
    if fProject.MidiDevices[i]=device then
      break;
  end;

  // event suchen
  objMidiEvent:=device.EventList.find(channel, key, typ);

  // gefundes event verarbeiten
  if assigned(objMidiEvent) then
  begin
    DmxValue:=0;
    DmxValue2:=0;

    case typ of
      etCC,
      etNote: begin
        if objMidiEvent.AutoNoteOff and not dontQueue then
        begin
          cancel:=false;
          if (objMidiEvent.EventQueue.count>0)  and not TMacConfig.gibConfig().NoCommandQueue then
          begin
            emu:=TEmulation.Create(TMacConfig.gibConfig().AutoNoteOffFrameWait);
            emu.MidiValue:=MidiValue;
            emu.typ:=typ;
            objMidiEvent.EventQueue.Enqueue(emu);

            cancel:=true;
          end;

          emu:=TEmulation.Create(TMacConfig.gibConfig().AutoNoteOffFrameWait);
          emu.MidiValue:=0;
          case typ of
            etNote: emu.typ:=etNoteOff;
            etCC: emu.typ:=etCCOff;
          end;
          objMidiEvent.EventQueue.Enqueue(emu);

          if cancel then
            exit;
        end;

        case objMidiEvent.MidiEventType of
          metNormal: begin
            DmxValue:=MidiValue shl 1;
            if DmxValue=254 then
              DmxValue:=255;
          end;
          metFaderEmulation: begin
            if (MidiValue and $40)=0 then
              ModifiyValue:=(max(MidiValue and $3f, 1))
            else
              ModifiyValue:=($80-MidiValue)*-1;

            DmxValue:=fCore.DmxHandler.getChannel(objMidiEvent.DmxChannel)+ModifiyValue;
          end;
          metTwoChannel: begin
            if (MidiValue and $40)=0 then
            begin
              DmxValue:=255;
              DmxValue2:=0;
              //
            end else begin
              DmxValue:=0;
              DmxValue2:=255;
            end;
          end;
        end;
      end;
      etNoteOff, etCCOff: begin
        DmxValue:=0;
        DmxValue2:=0;
      end;
    end;

    UpdateChannel(objMidiEvent.DmxChannel, DmxValue);

    if objMidiEvent.MidiEventType = metTwoChannel then
      UpdateChannel(objMidiEvent.DmxChannel2, DmxValue2);

    // neumalen für den neuen DMX-Wert
    node:=FindObjectInTree(objMidiEvent);
    vstProjekt.InvalidateNode(node);
    node:=node.Parent;
    vstProjekt.InvalidateNode(node);
  end;
end;

end.

