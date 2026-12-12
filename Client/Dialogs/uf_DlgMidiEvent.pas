unit uf_DlgMidiEvent;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  uf_DlgBasic,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  uc_klassen;

type
  TFindFreeDmxChannelFunction = function(): integer of object;
  TIsDmxValueInUse = function(const Dmx: integer): boolean of object;

  TfrmDlgMidiEvent = class(TfrmDlgBasic)
    cbAutoNoteOff: TCheckBox;
    rbNormalMode: TRadioButton;
    rbFaderEmulation: TRadioButton;
    rbTwoChannelMode: TRadioButton;
    Label1: TLabel;
    lblDmxChannel: TLabel;
    edtDmxChannel: TEdit;
    lblDmxChannel2: TLabel;
    edtDmxChannel2: TEdit;
    pnlOptions: TPanel;
    pnlEvent: TPanel;
    pnlMonitor: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    ComboBox1: TComboBox;
    Edit1: TEdit;
    Edit2: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    procedure ModeClickDmxChannel2Change(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    fonIsChannelInuse: TIsDmxValueInUse;
    fonFindFreeDmxChannelFunction: TFindFreeDmxChannelFunction;
    function getMidiEventType: TMidiEventTypes;
    procedure setMidiEventType(const Value: TMidiEventTypes);
    function getDmxChannel: Integer;
    procedure setDmxChannel(const Value: Integer);
    function getDmxChannel2: Integer;
    procedure setDmxChannel2(const Value: Integer);
    procedure SetDmxChannel2Enabled(const Value: boolean);
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
    property MidiEventType: TMidiEventTypes read getMidiEventType write setMidiEventType;
    property DmxChannel: Integer read getDmxChannel write setDmxChannel;
    property DmxChannel2: Integer read getDmxChannel2 write setDmxChannel2;

    property onIsChannelInUseCheck: TIsDmxValueInUse read fonIsChannelInuse write fonIsChannelInuse;
    property onFindFreeDmxChannelFunction: TFindFreeDmxChannelFunction read fonFindFreeDmxChannelFunction write fonFindFreeDmxChannelFunction;
  end;

implementation

{$R *.dfm}

uses
  uc_helpers;

{ TfrmDlgMidiEvent }

procedure TfrmDlgMidiEvent.btn_okClick(Sender: TObject);
var
  dmx,
  dmx2: integer;
begin
  try
    if not TDmxConverter.TryStringToDmx(edtDmxChannel.Text, dmx) or (dmx<1) or (dmx>maxChannels) or (assigned(fonIsChannelInuse) and fonIsChannelInuse(dmx)) then
      raise Exception.Create('DMX Channel 1 is not valid or already in use.');

    if (MidiEventType=metTwoChannel) then
    begin
      if (not TDmxConverter.TryStringToDmx(edtDmxChannel2.Text, dmx2) or (dmx2<1) or (dmx2>maxChannels) or (assigned(fonIsChannelInuse) and fonIsChannelInuse(dmx2)) or (dmx=dmx2)) then
      raise Exception.Create('DMX Channel 2 is not valid or already in use.');
    end;
  except
    on e: Exception do
    begin
      MessageDlg(e.Message, mtError, [mbok], -1);
      ModalResult:=mrNone;
    end;
  end;
end;

procedure TfrmDlgMidiEvent.FormShow(Sender: TObject);
begin
  inherited;
  ClientHeight:=pnlOptions.Height+pnl_1.Height+pnl_2.Height;
  if pnlEvent.Visible then
    ClientHeight:=ClientHeight+pnlEvent.Height;
  if pnlMonitor.Visible then
    ClientHeight:=ClientHeight+pnlMonitor.Height;
end;

function TfrmDlgMidiEvent.getDmxChannel: Integer;
begin
  TDmxConverter.TryStringToDmx(edtDmxChannel.Text, result);
end;

function TfrmDlgMidiEvent.getDmxChannel2: Integer;
begin
  if MidiEventType=metTwoChannel then
    TDmxConverter.TryStringToDmx(edtDmxChannel2.Text, result)
  else
    result:=word.MaxValue;
end;

function TfrmDlgMidiEvent.getMidiEventType: TMidiEventTypes;
begin
  result:=metNormal;
  if rbFaderEmulation.Checked then
    result:=metFaderEmulation;
  if rbTwoChannelMode.Checked then
    result:=metTwoChannel;
end;

procedure TfrmDlgMidiEvent.ModeClickDmxChannel2Change(Sender: TObject);
begin
  SetDmxChannel2Enabled(MidiEventType=metTwoChannel);
end;

procedure TfrmDlgMidiEvent.setDmxChannel(const Value: Integer);
begin
  edtDmxChannel.Text:=TDmxConverter.DmxToString(Value);
end;

procedure TfrmDlgMidiEvent.setDmxChannel2(const Value: Integer);
begin
  if word.MaxValue<>Value then
    edtDmxChannel2.Text:=TDmxConverter.DmxToString(Value)
  else
    edtDmxChannel2.Text:='';
end;

procedure TfrmDlgMidiEvent.SetDmxChannel2Enabled(const Value: boolean);
begin
  edtDmxChannel2.Enabled:=Value;
  lblDmxChannel2.Enabled:=Value;
  if Value and (edtDmxChannel2.Text='') and assigned(fonFindFreeDmxChannelFunction) then
    DmxChannel2:=fonFindFreeDmxChannelFunction();
end;

procedure TfrmDlgMidiEvent.setMidiEventType(const Value: TMidiEventTypes);
begin
  SetDmxChannel2Enabled(false);
  case value of
    metNormal: begin
      rbNormalMode.Checked:=true;
    end;
    metFaderEmulation: begin
      rbFaderEmulation.Checked:=true;
    end;
    metTwoChannel: begin
      rbTwoChannelMode.Checked:=true;
      SetDmxChannel2Enabled(true);
    end;
  end;
end;


end.
