unit u_helper;

interface

uses
  Classes,
  SysUtils;

function UnixTimeStampToDateTime(timestamp: cardinal): TDateTime;
procedure StrToSysExStream(const aString: string; const aStream: TMemoryStream);

type
  TIPv4 = record
    a, b, c, d: integer;
  end;

function parseIp(sIpv4: String): TIPv4;

implementation

uses
  System.RegularExpressions;

function UnixTimeStampToDateTime(timestamp: cardinal): TDateTime;
begin
  Result := ((timestamp + 7200) / 86400) + UnixDateDelta;
end;

function parseIp(sIpv4: String): TIPv4;
var
  Groups: TMatch;
begin
  with TRegEx.Create('^([0-9]{1,3})\.([0-9]{1,3})\.([0-9]{1,3})\.([0-9]{1,3})$') do
  try
    Groups:=Match(sIpv4);
    if groups.Success then
    with result do
    begin
      a:=StrToInt(Groups.Groups.Item[1].Value);
      if a>255 then
        raise Exception.Create('>255');
      b:=StrToInt(Groups.Groups.Item[2].Value);
      if b>255 then
        raise Exception.Create('>255');
      c:=StrToInt(Groups.Groups.Item[3].Value);
      if c>255 then
        raise Exception.Create('>255');
      d:=StrToInt(Groups.Groups.Item[4].Value);
      if d>255 then
        raise Exception.Create('>255');
    end else
      raise Exception.Create('IP not found.');
  finally
  end;
end;

procedure StrToSysExStream(const aString: string; const aStream: TMemoryStream);
var
  i: integer;
  lStr: string;
  b: byte;
begin
  lStr:=StringReplace(AnsiUpperCase(aString), ' ', '', [rfReplaceAll]);
  aStream.Position := 0;
  aStream.Size:=lStr.Length div 2;

  i:=1;
  while (i<lStr.Length) do
  begin
    b:=strtoint('$'+copy(lStr, i, 2));
    aStream.Write(b, sizeof(b));
    inc(i, 2);
  end;
end;

end.
