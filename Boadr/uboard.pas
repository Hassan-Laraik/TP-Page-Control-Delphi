unit uBoard;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, ShellCtrls,
  StdCtrls, FileCtrl, ComCtrls, ButtonPanel, Grids, ZDataset, TAGraph,
  TASources, TADbSource, TASeries,TAChartUtils;

type

  { TFrmBiard }

  TFrmBiard = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Chart1: TChart;
    BarSeries1: TBarSeries;
    FileListBox1: TFileListBox;
    Image1: TImage;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    ShellListView1: TShellListView;
    ZQuery1: TZQuery;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FileListBox1Click(Sender: TObject);

    procedure ShellListView1SelectItem(Sender: TObject; Item: TListItem;
      Selected: Boolean);
  private
    procedure AfficherStagiairesParFiliere;
    procedure ChargerStatistiques;
    procedure ConfigurerChart;

  public

  end;

var
  FrmBiard: TFrmBiard;

implementation
    uses uDM ;
{$R *.lfm}

{ TFrmBiard }

procedure TFrmBiard.Button1Click(Sender: TObject);
begin
 //FileListBox1.Directory
  ShellListView1.Mask := '*.jpg;*.jpeg;*.png;*.bmp;';
  ShellListView1.Root:= IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))+'images');

 //ExtractFilePath(ParamStr(0))

end;

procedure TFrmBiard.Button2Click(Sender: TObject);
begin
     FileListBox1.Directory := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))+'images');
end;

procedure TFrmBiard.Button3Click(Sender: TObject);
begin
     ConfigurerChart  ;
   AfficherStagiairesParFiliere;
end;

procedure TFrmBiard.Button4Click(Sender: TObject);
begin
  ConfigurerChart;
  ChargerStatistiques;
end;

procedure TFrmBiard.FileListBox1Click(Sender: TObject);
var
  CheminImage : string;
begin
  FileListBox1.Items[FileListBox1.ItemIndex];
   CheminImage := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))+'images')+ FileListBox1.Items[FileListBox1.ItemIndex]  ;
  if FileExists(CheminImage) then
      Image1.Picture.LoadFromFile(CheminImage);
end;



procedure TFrmBiard.ShellListView1SelectItem(Sender: TObject; Item: TListItem;Selected: Boolean);
var
  CheminImage : string;
begin
  CheminImage := ShellListView1.GetPathFromItem(Item);
      if FileExists(CheminImage) then
      Image1.Picture.LoadFromFile(CheminImage);
end;

procedure TFrmBiard.AfficherStagiairesParFiliere;
begin
  ZQuery1.Close;

  ZQuery1.SQL.Text :=
    'SELECT f.libelle AS filiere, COUNT(s.id) AS nombre ' +
    'FROM filiere f ' +
    'LEFT JOIN stagiaire s ON s.id_filiere = f.id ' +
    'GROUP BY f.id, f.libelle ' +
    'ORDER BY f.libelle';

  ZQuery1.Open;

  BarSeries1.Clear;
  Chart1.Title.Text.Text :=
    'Nombre de stagiaires par filière';

  while not ZQuery1.EOF do
  begin
    BarSeries1.Add(
      ZQuery1.FieldByName('nombre').AsFloat,
      ZQuery1.FieldByName('filiere').AsString
    );

    ZQuery1.Next;
  end;

 // Chart1.Title.Text.Text := 'Nombre de stagiaires par filière';
 // Chart1.Legend.Visible := False;
end;

procedure TFrmBiard.ConfigurerChart;
begin
  // Titre du graphique
  Chart1.Title.Text.Text :=
    'Répartition des stagiaires par filière';

  Chart1.Title.Visible := True;

  // Légende
  Chart1.Legend.Visible := True;

  // Axes
  Chart1.BottomAxis.Title.Caption := 'Filières';
  Chart1.BottomAxis.Title.Visible := True;

  Chart1.BottomAxis.Marks.Visible := True;
  Chart1.BottomAxis.Marks.Style :=  smsLegend ;//smsLabel;

  Chart1.LeftAxis.Title.Caption := 'Nombre de stagiaires';
  Chart1.LeftAxis.Title.Visible := True;

  // Grille
  Chart1.LeftAxis.Grid.Visible := True;
  Chart1.BottomAxis.Grid.Visible := False;

  // Série
  BarSeries1.Title := 'Nombre de stagiaires';

  // Étiquettes
  BarSeries1.Marks.Visible := True;

  BarSeries1.BarBrush.Color := clSkyBlue;


  // Largeur des barres
  BarSeries1.BarWidthPercent := 80;
end;

procedure TFrmBiard.ChargerStatistiques;

begin

  ZQuery1.Close;

  ZQuery1.SQL.Text :=
    'SELECT f.libelle AS filiere, COUNT(s.id) AS nombre ' +
    'FROM filiere f ' +
    'LEFT JOIN stagiaire s ON s.id_filiere = f.id ' +
    'GROUP BY f.id, f.libelle ' +
    'ORDER BY f.id';

  ZQuery1.Open;

  BarSeries1.Clear;

  while not ZQuery1.EOF do
  begin
    BarSeries1.Add(
      ZQuery1.FieldByName('nombre').AsFloat,
      ZQuery1.FieldByName('filiere').AsString

    );

    ZQuery1.Next;
  end;

  ZQuery1.Close;
   // Afficher les noms des filières sur l'axe horizontal
  Chart1.BottomAxis.Marks.Source := BarSeries1.ListSource;
  Chart1.BottomAxis.Marks.Style := smsLabel;
  Chart1.Invalidate;






end;

end.

