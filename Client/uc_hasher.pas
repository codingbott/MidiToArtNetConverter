unit uc_hasher;

interface

type
  THasher = class
  public
    class function HashMd5(str: string): string; static;
  end;

implementation

uses
  IdGlobal,
  IdHash,
  IdHashMessageDigest;

{ THasher }

class function THasher.HashMd5(str: string): string;
begin
  with TIdHashMessageDigest5.Create() do
  try
    result:=HashStringAsHex(str);
  finally
    free();
  end;
end;

end.
