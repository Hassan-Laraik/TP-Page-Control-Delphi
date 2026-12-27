unit uPrincipale;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ComCtrls, ExtCtrls,
  DBGrids, StdCtrls, DBCtrls, DBExtCtrls, ExtDlgs,db,FileUtil, Types;


type

  { TFrmPrincipale }

  TFrmPrincipale = class(TForm)
    BtnAddPhoto: TButton;
    BtnAnnuler: TButton;
    BtnEditer: TButton;
    BtnEffacerPhoto: TButton;
    BtnNouveau: TButton;
    BtnRechercher: TButton;
    BtnRetour: TButton;
    BtnSupprimer: TButton;
    BtnValider: TButton;
    Button2: TButton;
    DBComboBox1: TDBComboBox;
    DBDateEdit1: TDBDateEdit;
    DBEdit1: TDBText;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit7: TDBEdit;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    EdtRechercheAny: TEdit;
    Panel4: TPanel;
    Panel5: TPanel;
    EdtRechercher: TEdit;
    Label1: TLabel;
    Label10: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    OpenPictureDialog1: TOpenPictureDialog;
    PageControl1: TPageControl;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel6: TPanel;
    Photo: TDBImage;
    TabParent: TTabSheet;
    TabChild: TTabSheet;
    procedure BtnAddPhotoClick(Sender: TObject);
    procedure BtnAnnulerClick(Sender: TObject);
    procedure BtnEditerClick(Sender: TObject);
    procedure BtnEffacerPhotoClick(Sender: TObject);
    procedure BtnNouveauClick(Sender: TObject);
    procedure BtnRechercherClick(Sender: TObject);
    procedure BtnRetourClick(Sender: TObject);
    procedure BtnSupprimerClick(Sender: TObject);
    procedure BtnValiderClick(Sender: TObject);
    procedure DBEdit2Change(Sender: TObject);
    procedure DBEdit2Click(Sender: TObject);
    procedure DBEdit2Enter(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure EdtRechercheAnyChange(Sender: TObject);
    procedure EdtRechercheAnyKeyPress(Sender: TObject; var Key: char);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TabChildContextPopup(Sender: TObject; MousePos: TPoint;
      var Handled: Boolean);
    procedure ChargerPhoto();
    procedure TabChildShow(Sender: TObject);
    procedure TabParentShow(Sender: TObject);
  private
     procedure GestionButtonCRUD();
  public

  end;

var
  FrmPrincipale: TFrmPrincipale;

implementation

uses uDM;



{$R *.lfm}


{ TFrmPrincipale }

procedure TFrmPrincipale.FormCreate(Sender: TObject);
begin
   PageControl1.ShowTabs:=false;
   PageControl1.ActivePage:= TabParent;
   GestionButtonCRUD();
end;

procedure TFrmPrincipale.BtnNouveauClick(Sender: TObject);
begin
   DM.NouveauClent();
  //PageControl1.ActivePage:= TabChild;
  GestionButtonCRUD();
end;

procedure TFrmPrincipale.BtnRechercherClick(Sender: TObject);
begin
  if trim(EdtRechercher.Text) = '' then exit;
  case BtnRechercher.Tag of
    0:begin
       Dm.RechercherClient('concat(raison,RIB,type) like  '+ QuotedStr('*'+EdtRechercher.Text+'*'));
       BtnRechercher.Caption:='Effacer';
       BtnRechercher.Tag:= 1 ;
       exit;
    end;
    1:begin
       DM.AnnulerRechercheClient();
       BtnRechercher.Caption:='Rechercher';
       BtnRechercher.Tag:=0;

       exit;
    end
  else ;
  end;



end;

procedure TFrmPrincipale.BtnRetourClick(Sender: TObject);
begin
  if DM.IsEditORINsertClient() then
  begin
      ShowMessage('Valider  ou Annuler Votre Operation D''Abord');
     exit;
  end;
  if BtnRetour.Caption = 'Suivant >>' then
          PageControl1.ActivePage := TabChild
  else
      PageControl1.ActivePage := TabParent;
end;

procedure TFrmPrincipale.BtnSupprimerClick(Sender: TObject);
begin
  if Not DM.SupprimerClient() then ShowMessage('Table Client Vides') else  ShowMessage('Supression Client Effecuée');
end;

procedure TFrmPrincipale.BtnValiderClick(Sender: TObject);
begin
  DM.ValiderClient();
   //PageControl1.ActivePage:= TabParent;
   GestionButtonCRUD();
end;

procedure TFrmPrincipale.DBEdit2Change(Sender: TObject);
begin
  GestionButtonCRUD();
end;

procedure TFrmPrincipale.DBEdit2Click(Sender: TObject);
begin
   GestionButtonCRUD();
end;

procedure TFrmPrincipale.DBEdit2Enter(Sender: TObject);
begin
  GestionButtonCRUD();
end;

procedure TFrmPrincipale.DBGrid1DblClick(Sender: TObject);
begin
  PageControl1.ActivePage := TabChild;
  GestionButtonCRUD();
end;

procedure TFrmPrincipale.EdtRechercheAnyChange(Sender: TObject);
var
   a : integer;
begin
  TryStrToInt( trim(EdtRechercheAny.Text),a)  ;

  DM.RevhercherById(a);
end;

procedure TFrmPrincipale.EdtRechercheAnyKeyPress(Sender: TObject; var Key: char
  );
begin
  //if  key = #0  then  EdtRechercheAny.Text:= '0';
end;

procedure TFrmPrincipale.BtnEditerClick(Sender: TObject);
begin
   DM.EditerClient();
  // PageControl1.ActivePage:= TabChild;
   GestionButtonCRUD();
end;

procedure TFrmPrincipale.BtnEffacerPhotoClick(Sender: TObject);
begin
//   if DM.IsEditORINsertClient() then
 //   begin
   //   //DM.ClearPohotoClient();
       //DM.ClearFieldClient('photo');
   //     Photo.Picture.Clear;
   // end else
   // begin
    Photo.Picture.Clear;
 //  end;


   //if  DM.isBrowzeClient() then  Photo.Picture.Clear;

      //si  etat = dsbrowze => charger photo sur le composant dbimage + mettre en mode  edit sortie
   if DM.isBrowzeClient() then
   begin
      DM.EditerClient();
      Photo.Picture.Clear;
      GestionButtonCRUD();
     exit;
   end;
   //si etat  = dsedit,dsinsert    => charger photo sur le composant dbimage sortie
   if DM.IsEditORINsertClient() then
   begin
     Photo.Picture.Clear;
     GestionButtonCRUD();
     exit;
   end;

end;

procedure TFrmPrincipale.BtnAnnulerClick(Sender: TObject);
begin
   DM.AnnulerClient();
   //PageControl1.ActivePage:= TabParent;
   GestionButtonCRUD();
end;

procedure TFrmPrincipale.BtnAddPhotoClick(Sender: TObject);
begin
   //si  etat = dsbrowze => charger photo sur le composant dbimage + mettre en mode  edit sortie
   if DM.isBrowzeClient() then
   begin
      DM.EditerClient();
      ChargerPhoto();
      GestionButtonCRUD();

     exit;
   end;
   //si etat  = dsedit,dsinsert    => charger photo sur le composant dbimage sortie
   if DM.IsEditORINsertClient() then
   begin
     ChargerPhoto();
     GestionButtonCRUD();
     exit;
   end;



end;


procedure TFrmPrincipale.FormShow(Sender: TObject);
begin
  self.WindowState:=wsMaximized;
end;

procedure TFrmPrincipale.TabChildContextPopup(Sender: TObject;
  MousePos: TPoint; var Handled: Boolean);
begin

end;

procedure TFrmPrincipale.ChargerPhoto();
begin
   if OpenPictureDialog1.Execute then
   begin
       if FileSize(OpenPictureDialog1.FileName) > 2 * 1024 * 1024 then
      begin
        ShowMessage('Image trop volumineuse (max 2 Mo)');
       // GestionButtonCRUD();
        Exit;
      end;

      Photo.Picture.LoadFromFile(OpenPictureDialog1.FileName);

    end;
end;

procedure TFrmPrincipale.TabChildShow(Sender: TObject);
begin
    BtnAddPhoto.Visible:=true;
  BtnEffacerPhoto.Visible:=True;
  BtnRetour.Caption:= '<< Retour';
end;

procedure TFrmPrincipale.TabParentShow(Sender: TObject);
begin
  BtnAddPhoto.Visible:=false;
  BtnEffacerPhoto.Visible:=false;
  BtnRetour.Caption:= 'Suivant >>';
end;

procedure TFrmPrincipale.GestionButtonCRUD();
begin
  BtnNouveau.Enabled:=  Not DM.IsEditORINsertClient();
  BtnEditer.Enabled:=  Not DM.IsEditORINsertClient();
  BtnAnnuler.Enabled:=  DM.IsEditORINsertClient();
  BtnValider.Enabled:= DM.IsEditORINsertClient();
  if DM.IsEditClient() then FrmPrincipale.Caption:= 'En Mode Modification';
  if DM.IsInsertClient() then FrmPrincipale.Caption:= 'En Mode Insertion';
  if DM.isBrowzeClient() then FrmPrincipale.Caption:= 'En Mode Exposition';

end;



end.

