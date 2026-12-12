unit uc_helpers;

interface

type
  TDmxConverter = class
  public
    class function DmxToString(Value: word): string;
    class function TryStringToDmx(Value: string; var output: integer): boolean;
  end;

implementation

uses
  uc_klassen,
  artnet_headers,
  System.SysUtils,
  System.RegularExpressions;

{ TDmxConverter }

class function TDmxConverter.DmxToString(Value: word): string;
begin
  Value:=Value-1;
  result:=Format('%d.%d', [(Value shr 9)+1, (Value and $1ff)+1]);
end;

class function TDmxConverter.TryStringToDmx(Value: string;
  var output: integer): boolean;
var
  r: TRegEx;
  m: TMatch;

  universe, channel: integer;
begin
  result:=false;

  // Eingabe als Universe.Channel
  r:=TRegex.Create('^(\d+)\.(\d+)$');
  m:=r.Match(Value);
  if m.Success then
  begin
    if TryStrToInt(m.Groups[1].Value, universe) and TryStrToInt(m.Groups[2].value, channel) and (channel<=MaxDataLength) and (universe<=maxUniverses) and (universe>0) and (channel>0) then
    begin
      output:=((universe-1) shl 9);
      output:=output+channel;
      result:=true;
    end;
    exit;
  end;

  // Eingabe als Kanal also "513".
  r:=TRegex.Create('^(\d+)$');
  m:=r.Match(Value);
  if m.Success then
  if m.Success then
  begin
    if TryStrToInt(m.Groups[1].Value, channel) and ((channel shr 9)<=maxUniverses) and (channel>0) then
    begin
      output:=channel;
      result:=true;
    end;
    exit;
  end;
end;

end.
