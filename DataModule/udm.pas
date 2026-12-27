unit uDM;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, ZConnection, ZDataset, ZAbstractRODataset;

type

  { TDM }

  TDM = class(TDataModule)
    DSClient: TDataSource;
    ZNX: TZConnection;
    ZTblClient: TZTable;
    ZTblClientcode_cli: TZIntegerField;
    ZTblClientFAX: TZRawStringField;
    ZTblClientinsctit: TZDateField;
    ZTblClientphoto: TZBlobField;
    ZTblClientraison: TZRawStringField;
    ZTblClientRIB: TZRawStringField;
    ZTblClientsiege: TZRawStringField;
    ZTblClienttelephone: TZRawStringField;
    ZTblClienttype: TZRawStringField;
    procedure ZTblClientphotoGetText(Sender: TField; var aText: string;
      DisplayText: Boolean);
  private

  public
    procedure NouveauClent();
    procedure EditerClient();
    function SupprimerClient: boolean;
    procedure AnnulerClient();
    procedure ValiderClient();
    function IsEditORINsertClient():Boolean;
    function  isBrowzeClient() :  Boolean;
    function IsInsertClient():Boolean;
    function IsEditClient():Boolean;
    procedure ClearPohotoClient;
    procedure ClearFieldClient(field: string);
    procedure RevhercherById(ID: Integer);
    procedure RechercherClient( flitrer : string);
    procedure AnnulerRechercheClient();
  end;

var
  DM: TDM;

implementation

{$R *.lfm}

{ TDM }

procedure TDM.ZTblClientphotoGetText(Sender: TField; var aText: string;
  DisplayText: Boolean);
begin
   if Sender.IsNull then
   begin
     aText:= 'Non Disponible';
   end else
   begin
       aText:= 'Disponible';
   end;
end;

procedure TDM.NouveauClent();
begin
  if IsEditORINsertClient() then exit;
   ZTblClient.Append;
end;

procedure TDM.EditerClient();
begin
   if IsEditORINsertClient() then exit;
  ZTblClient.Edit;
end;

Function TDM.SupprimerClient():boolean;
begin
  result := false;
  if ZTblClient.IsEmpty then exit  ;
  ZTblClient.Delete;
  Result := True;
end;

procedure TDM.AnnulerClient();
begin
   if IsEditORINsertClient() then
  ZTblClient.Cancel;
end;

procedure TDM.ValiderClient();
begin
   if IsEditORINsertClient() then
  ZTblClient.Post;
end;

function TDM.IsEditORINsertClient(): Boolean;
begin
  result := (ZTblClient.State in [dsInsert,dsEdit]);
end;

function TDM.isBrowzeClient(): Boolean;
begin

  result := (ZTblClient.State in [dsBrowse]);
  //if Result then ZTblClient.Edit;
end;

function TDM.IsInsertClient(): Boolean;
begin
  
  result := (ZTblClient.State in [dsInsert]);
 // if Result then ZTblClient.Edit;
end;

function TDM.IsEditClient(): Boolean;
begin
   result := (ZTblClient.State in [dsEdit]);
end;

procedure TDM.ClearPohotoClient;
begin
  ZtblClient.FieldByName('photo').Clear;
end;

procedure TDM.ClearFieldClient(field: string);
begin
  ZTblClient.FieldByName(field).Clear;
end;

procedure TDM.RevhercherById(ID: Integer);
begin

  ZTblClient.Filtered:=False;
  ZTblClient.Filter:= 'code_cli = ' + IntToStr(ID) ;
  ZTblClient.Filtered:=True;
  if ZTblClient.IsEmpty  then ZTblClient.Filtered:= false;
end;

procedure TDM.RechercherClient(flitrer: string);
begin
   ZTblClient.Filtered:=false;
   ZTblClient.Filter := flitrer;
   ZTblClient.Filtered:=True;
end;

procedure TDM.AnnulerRechercheClient();
begin
   ZTblClient.Filtered:=false;
end;

end.

