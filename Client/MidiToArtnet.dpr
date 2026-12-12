program MidiToArtnet;

uses
  FastMM4,
  Forms,
  artnet_headers in 'artnet_headers.pas',
  uusb in 'uusb.pas',
  midi in 'midi.pas',
  artnet in 'artnet.pas',
  uc_klassen in 'uc_klassen.pas',
  uf_main in 'uf_main.pas' {FrmMainWindow},
  uf_DlgBasic in 'Dialogs\uf_DlgBasic.pas' {frmDlgBasic},
  uf_DlgMidiDevice in 'Dialogs\uf_DlgMidiDevice.pas' {frmDlgMidiDevice},
  uf_DlgProject in 'Dialogs\uf_DlgProject.pas' {frmDlgProject},
  uc_xml in 'uc_xml.pas',
  MSXML2_TLB in 'MSXML2_TLB.pas',
  u_helper in 'u_helper.pas',
  uf_DlgAbout in 'Dialogs\uf_DlgAbout.pas' {frmAbout},
  u_versionsinfo in 'u_versionsinfo.pas',
  uf_DlgMidiEvent in 'Dialogs\uf_DlgMidiEvent.pas' {frmDlgMidiEvent},
  uc_core in 'uc_core.pas',
  uc_macconfig in 'uc_macconfig.pas',
  uc_hasher in 'uc_hasher.pas',
  uc_helpers in 'uc_helpers.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Midi to Art-Net converter';
  Application.CreateForm(TfrmMainWindow, frmMainWindow);
  Application.Run;
end.
