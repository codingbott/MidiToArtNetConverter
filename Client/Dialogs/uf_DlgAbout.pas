unit uf_DlgAbout;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uf_DlgBasic, ExtCtrls, StdCtrls;

type
  TfrmAbout = class(TfrmDlgBasic)
    img1: TImage;
    pnl1: TPanel;
    lbl1: TLabel;
    lblVersionString: TLabel;
    mmoText: TMemo;
    procedure FormCreate(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  frmAbout: TfrmAbout;

implementation

uses
  u_versionsinfo;

{$R *.dfm}

procedure TfrmAbout.FormCreate(Sender: TObject);
begin
  lblVersionString.Caption:=str_fileversion;
end;

end.
