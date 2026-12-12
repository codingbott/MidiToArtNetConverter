unit uf_DlgMidiDevice;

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
  uf_DlgBasic,
  StdCtrls,
  ExtCtrls,
  System.UITypes;

type
  TfrmDlgMidiDevice = class(TfrmDlgBasic)
    Label1: TLabel;
    cbo_midi_device: TComboBox;
    lblSysEx: TLabel;
    mmoSysEx: TMemo;
    procedure btn_1Click(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

implementation

uses
  System.RegularExpressions;

{$R *.dfm}

procedure TfrmDlgMidiDevice.btn_1Click(Sender: TObject);
var
  r: TRegEx;
  Groups: TMatch;
begin
  if cbo_midi_device.ItemIndex=-1 then
  begin
    MessageDlg('Select a MIDI device first, please.', mtError, [mbOK], 0);
    ModalResult:=mrNone;
  end;

  r:=TRegEx.Create('^([A-Fa-f0-9]{2}\s*)*$', [roIgnoreCase, roMultiLine, roSingleLine, roExplicitCapture]);
  try
    mmoSysEx.text:=trim(LowerCase(mmoSysEx.Text));
    if mmoSysEx.text<>'' then
    begin
      Groups:=r.Match(mmoSysEx.text);
      if not groups.Success then
      begin
        MessageDlg('Check SysEx, please. Must be like 3A 43 12 or same but without spaces.', mtError, [mbOK], 0);
        ModalResult:=mrNone;
      end;
    end;
  finally
  end;
end;

end.
