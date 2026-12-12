unit uf_DlgProject;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, uf_DlgBasic, uc_klassen, Vcl.ComCtrls;

const
  wm_cbochoose = wm_user+3934;

type
  TGetTargetCallback = procedure (var liste: RArtnetArtgetArray) of object;

  TEditReihe = record
    edtTargetIp: TCombobox;
    edtTargetNetwork,
    edtTargetSubnet,
    edtTargetUniverse: TEdit;
  end;

  TEdits = array[1..maxUniverses] of TEditReihe;

  TfrmDlgProject = class(TfrmDlgBasic)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    edtTargetNetwork1: TEdit;
    edtTargetSubnet1: TEdit;
    edtTargetUniverse1: TEdit;
    lblSubnet: TLabel;
    lblNetowrk: TLabel;
    lblTargetIp: TLabel;
    lblTargetUniverse: TLabel;
    edtLocalIp: TEdit;
    Label3: TLabel;
    edtTargetIp1: TComboBox;
    edtBomacUniverse1: TEdit;
    edtTargetNetwork2: TEdit;
    edtTargetSubnet2: TEdit;
    edtTargetUniverse2: TEdit;
    edtTargetIp2: TComboBox;
    edtBomacUniverse2: TEdit;
    edtTargetNetwork3: TEdit;
    edtTargetSubnet3: TEdit;
    edtTargetUniverse3: TEdit;
    edtTargetIp3: TComboBox;
    edtBomacUniverse3: TEdit;
    edtTargetNetwork4: TEdit;
    edtTargetSubnet4: TEdit;
    edtTargetUniverse4: TEdit;
    edtTargetIp4: TComboBox;
    edtBomacUniverse4: TEdit;
    edtTargetNetwork5: TEdit;
    edtTargetSubnet5: TEdit;
    edtTargetUniverse5: TEdit;
    edtTargetIp5: TComboBox;
    edtBomacUniverse5: TEdit;
    edtTargetNetwork6: TEdit;
    edtTargetSubnet6: TEdit;
    edtTargetUniverse6: TEdit;
    edtTargetIp6: TComboBox;
    edtBomacUniverse6: TEdit;
    edtTargetNetwork7: TEdit;
    edtTargetSubnet7: TEdit;
    edtTargetUniverse7: TEdit;
    edtTargetIp7: TComboBox;
    edtBomacUniverse7: TEdit;
    edtTargetNetwork8: TEdit;
    edtTargetSubnet8: TEdit;
    edtTargetUniverse8: TEdit;
    edtTargetIp8: TComboBox;
    edtBomacUniverse8: TEdit;
    BalloonHint1: TBalloonHint;
    BalloonHint2: TBalloonHint;
    procedure btn_okClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtTargetIpSelect(Sender: TObject);
    procedure edtTargetIpDropDown(Sender: TObject);
    procedure TabSheet2Show(Sender: TObject);
  private
    { Private-Deklarationen }
    fEdits: TEdits;
    fArtNetTargets: RArtnetArtgetArray;
    fGetTargetCallback: TGetTargetCallback;
    procedure GenerateItemList(list: TStrings);
    procedure tryAddBroadCastIp(ip: Integer);
    procedure wmcbochoose(var Message: TMessage); message wm_cbochoose;
    function editsValid(edtTargetIp: TCombobox; edtTargetNetwork,
      edtTargetSubnet, edtTargetUniverse: TEdit): boolean;
    function getArtNetUniverse(edtTargetNetwork, edtTargetSubnet,
      edtTargetUniverse: string): Word;
  public
    { Public-Deklarationen }
    procedure Load(project: TMidiArtnetProject);
    procedure Save(project: TMidiArtnetProject);

    property onGetTargetCallback: TGetTargetCallback read fGetTargetCallback write fGetTargetCallback;
  end;

implementation

{$R *.dfm}

uses
  u_helper,
  uiTypes,
  artnet_headers,
  artnet,
  math;

resourcestring
  StrNotUsed = '<not used>';

function TfrmDlgProject.editsValid(edtTargetIp: TCombobox; edtTargetNetwork, edtTargetSubnet, edtTargetUniverse: TEdit): boolean;
var
  tmpInt: integer;
  RemoteIp: TIPv4;
  s: string;
begin
  result:=true;
  s:=trim(edtTargetIp.text);
  if (s='') or (s=StrNotUsed) then
    exit;

  try
    RemoteIp:=parseIp(s);
  except
    TabSheet1.Show;
    edtTargetIp.SetFocus;
    MessageDlg('Check target IP, please.', mtError, [mbOK], 0);
    result:=false;
    Exit;
  end;
  if (RemoteIp.a<>NETID0) and (RemoteIp.a<>NETID1) then
    if MessageDlg(
      format('You are not using an IP range from Art-Net for remote IP (%d.* or %d.*)! Use it anyway?',[NETID0, NETID1]), mtWarning, [mbYes, mbNo], 0)=mrno then
    begin
      result:=false;
      Exit;
    end;

  try
    if not TryStrToInt(edtTargetNetwork.text, tmpInt) then
      raise Exception.Create('Network');
    if (tmpInt<0) or (tmpInt>127) then
      raise Exception.Create('Network');
  except
    TabSheet1.Show;
    edtTargetNetwork.SetFocus;
    MessageDlg('Check network, please.', mtError, [mbOK], 0);
    result:=false;
    Exit;
  end;

  try
    if not TryStrToInt('$'+edtTargetSubnet.text, tmpInt) then
      raise Exception.Create('Subnet');
    if (tmpInt<0) or (tmpInt>$f) then
      raise Exception.Create('Subnet');
  except
    TabSheet1.Show;
    edtTargetSubnet.SetFocus;
    MessageDlg('Check subnet, please.', mtError, [mbOK], 0);
    result:=false;
    Exit;
  end;

  try
    if not TryStrToInt('$'+edtTargetUniverse.text, tmpInt) then
      raise Exception.Create('Universe');
    if (tmpInt<0) or (tmpInt>$f) then
      raise Exception.Create('Universe');
  except
    TabSheet1.Show;
    edtTargetUniverse.SetFocus;
    MessageDlg('Check universum, please.', mtError, [mbOK], 0);
    result:=false;
    Exit;
  end;
end;

procedure TfrmDlgProject.btn_okClick(Sender: TObject);
var
  i, j: integer;
  s: string;
  LocalIp: TIPv4;
  wert1, wert2: word;
begin
  for I:=1 to maxUniverses do
    with fEdits[i] do
      if not editsValid(edtTargetIp, edtTargetNetwork, edtTargetSubnet, edtTargetUniverse) then
      begin
        ModalResult:=mrNone;
        exit;
      end;

  s:=trim(edtLocalIp.text);
  if s<>'' then
  begin
    try
      LocalIp:=parseIp(s);
    except
      TabSheet2.Show;
      edtLocalIp.SetFocus;
      MessageDlg('Check target IP, please.', mtError, [mbOK], 0);
      ModalResult:=mrNone;
      Exit;
    end;
    if (LocalIp.a<>NETID0) and (LocalIp.a<>NETID1) then
      if MessageDlg(
        format('You are not using an IP range from Art-Net for local IP (%d.* or %d.*)! Use it anyway?',[NETID0, NETID1]), mtWarning, [mbYes, mbNo], 0)=mrno then
      begin
        ModalResult:=mrNone;
        Exit;
      end;

  end;
  for i:=1 to maxUniverses-1 do
  begin
    s:=Trim(fEdits[i].edtTargetIp.text);
    if (s='') or (s=StrNotUsed) then
      Continue;

    with fEdits[i] do
      wert1:=getArtNetUniverse(edtTargetNetwork.text, edtTargetSubnet.text, edtTargetUniverse.text);

    for j:=i+1 to maxUniverses do
    begin
      s:=Trim(fEdits[j].edtTargetIp.text);
      if (s='') or (s=StrNotUsed) then
        Continue;

      with fEdits[j] do
        wert2:=getArtNetUniverse(edtTargetNetwork.text, edtTargetSubnet.text, edtTargetUniverse.text);

      if wert1=wert2 then
      begin
        MessageDlg('At least two bomac universes send into the same Art-Net universe.', mtError, [mbOK], 0);
        ModalResult:=mrNone;
        exit;
      end;
    end;
  end;

end;

function TfrmDlgProject.getArtNetUniverse(edtTargetNetwork, edtTargetSubnet, edtTargetUniverse: string): Word;
begin
  result:=
    (StrToInt(edtTargetNetwork) shl 8)
    or (StrToInt('$'+edtTargetSubnet) shl 4)
    or (StrToInt('$'+edtTargetUniverse));
end;

procedure TfrmDlgProject.edtTargetIpDropDown(Sender: TObject);
var
  cbo: TComboBox;
begin
  if not (sender is TComboBox) then
    exit;

  cbo:=TComboBox(sender);
  SendMessage(cbo.Handle, CB_SETDROPPEDWIDTH, width-cbo.Left*2, 0);
  GenerateItemList(cbo.Items);
end;

procedure TfrmDlgProject.GenerateItemList(list: TStrings);
var
  i: integer;
begin
  list.Clear;
  list.add(StrNotUsed);

  SetLength(fArtNetTargets, 0);

  if assigned(fGetTargetCallback) then
  begin
    fGetTargetCallback(fArtNetTargets);
  end;

  tryAddBroadCastIp(NETID0);
  tryAddBroadCastIp(NETID1);

  for i:=Low(fArtNetTargets) to High(fArtNetTargets) do
  with fArtnetTargets[i] do
  begin
    list.Add(
        format('%s (%d.%d.%d.%d) - %d.%x.%x', [Name,  BoxAddr.IP[1], BoxAddr.IP[2], BoxAddr.IP[3], BoxAddr.IP[4], Network, Subnet, Universe])
    );
  end;
end;

procedure TfrmDlgProject.edtTargetIpSelect(Sender: TObject);
var
  cbo: TComboBox;
begin
  if not (sender is TComboBox) then
    exit;

  cbo:=TComboBox(sender);
  case cbo.ItemIndex of
    -1: ;
    0: begin
      with fEdits[cbo.Tag] do
      begin
        edtTargetIp.text:='';
        edtTargetNetwork.text:='';
        edtTargetSubnet.text:='';
        edtTargetUniverse.text:='';
      end;
    end;
    else begin
      with fArtnetTargets[cbo.ItemIndex-1], fEdits[cbo.Tag] do
      begin
        // Die Combobox muss später ausgefüllt werden.
        PostMessage(self.Handle, wm_cbochoose, cbo.ItemIndex-1, cbo.Tag);
//        with BoxAddr do
//          edtTargetIp.text:=format('%d.%d.%d.%d', [IP[1], IP[2], IP[3], IP[4]]);

        edtTargetNetwork.text:=format('%d', [Network]);
        edtTargetSubnet.text:=format('%x', [Subnet]);
        edtTargetUniverse.text:=format('%x', [Universe]);

        if (OemId=$04B4) and (manufacturer=$4D41) then
          BalloonHint1.ShowHint(edtTargetNetwork);
      end;
    end;
  end;
end;

procedure TfrmDlgProject.FormCreate(Sender: TObject);
var
  i: integer;
begin
  PageControl1.ActivePageIndex:=0;
  SetLength(fArtNetTargets, 0);

  BalloonHint1.Title:='Problem with MA-Lighting Consoles';
  BalloonHint1.Description:='You need to verify the network, because GrandMA2 version 3.1 or higher has a bug which does not transfer this value correctly!';

  BalloonHint2.Title:='Problem with your network configuration';
  BalloonHint2.Description:='You need to assign at least one Art-Net IP to your network adapter, to use this field.';

  for I:=1 to maxUniverses do
  with fEdits[i] do
  begin
    edtTargetIp:=TabSheet1.FindChildControl(format('edtTargetIp%d', [i])) as TCombobox;
    edtTargetNetwork:=TabSheet1.FindChildControl(format('edtTargetNetwork%d', [i])) as TEdit;
    edtTargetSubnet:=TabSheet1.FindChildControl(format('edtTargetSubnet%d', [i])) as TEdit;
    edtTargetUniverse:=TabSheet1.FindChildControl(format('edtTargetUniverse%d', [i])) as TEdit;
  end;
end;

procedure TfrmDlgProject.Load(project: TMidiArtnetProject);
var
  i: integer;
begin
  edtLocalIp.Text:=project.LocalIp;

  for i:=1 to maxUniverses do
  with fEdits[i] do
  begin
    if project.ArtNetSetting[i].RemoteIp='' then
    begin
      edtTargetIp.ItemIndex:=0;
      edtTargetUniverse.Text:='';
      edtTargetNetwork.text:='';
      edtTargetSubnet.text:='';
      edtTargetUniverse.text:='';
    end else begin
      edtTargetIp.Text:=project.ArtNetSetting[i].RemoteIp;

      edtTargetUniverse.Text:=inttostr(project.ArtNetSetting[i].Universe);
      edtTargetNetwork.text:=format('%d', [project.ArtNetSetting[i].Network]);
      edtTargetSubnet.text:=format('%x', [project.ArtNetSetting[i].Subnet]);
      edtTargetUniverse.text:=format('%x', [project.ArtNetSetting[i].Universe]);
    end;
  end;
end;

procedure TfrmDlgProject.tryAddBroadCastIp(ip: Integer);
var
  i: integer;
  artnetUniverse: integer;
  s: string;
begin
  artnetUniverse:=-1;
  for i:=1 to maxUniverses-1 do
  begin
    s:=Trim(fEdits[i].edtTargetIp.text);
    if (s='') or (s=StrNotUsed) then
      Continue;

    with fEdits[i] do
      artnetUniverse:=max(
        getArtNetUniverse(edtTargetNetwork.text, edtTargetSubnet.text, edtTargetUniverse.text),
        artnetUniverse);
  end;

  if TArtnet.IpNetAvailible(ip) then
  begin
    Inc(artnetUniverse);

    i := Length(fArtNetTargets) + 1;
    SetLength(fArtNetTargets, i);
    with fArtNetTargets[i - 1] do
    begin
      BoxAddr.IP[1] := ip;
      BoxAddr.IP[2] := 255;
      BoxAddr.IP[3] := 255;
      BoxAddr.IP[4] := 255;

      Network := artnetUniverse shr 8;
      Subnet := (artnetUniverse shr 4) and $f;
      Universe := artnetUniverse and $f;

      Name := 'Art-Net broadcast';
    end;
  end;
end;

procedure TfrmDlgProject.Save(project: TMidiArtnetProject);
var
  setting: TArtNetSetting;
  i: integer;
  s: string;
begin
  project.LocalIp:=edtLocalIp.Text;

  for i:=1 to maxUniverses do
  with fEdits[i] do
  begin
    s:=trim(edtTargetIp.Text);
    if (s=StrNotUsed) then
      s:='';

    setting.RemoteIp:=s;
    if s<>'' then
    begin
      setting.Network:=StrToInt(edtTargetNetwork.Text);
      setting.Subnet:=StrToInt('$'+edtTargetSubnet.Text);
      setting.Universe:=StrToInt('$'+edtTargetUniverse.Text);
    end;

    project.ArtNetSetting[i]:=setting;
  end;
end;

procedure TfrmDlgProject.TabSheet2Show(Sender: TObject);
begin
  if not TArtnet.IpNetAvailible(NETID0) and not TArtnet.IpNetAvailible(NETID1) then
    BalloonHint2.ShowHint(edtLocalIp);
end;

procedure TfrmDlgProject.wmcbochoose(var Message: TMessage);
begin
  with fArtnetTargets[message.WParam], fEdits[Message.LParam] do
  begin
    with BoxAddr do
      edtTargetIp.text:=format('%d.%d.%d.%d', [IP[1], IP[2], IP[3], IP[4]]);
  end;
end;

end.
