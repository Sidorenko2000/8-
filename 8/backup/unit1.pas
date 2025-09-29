unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, IBConnection, SQLDB, DB, Forms, Controls, Graphics,
  Dialogs, DBGrids, DBCtrls, StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    DBNavigator1: TDBNavigator;
    IBConnection1: TIBConnection;
    SQLQuery1: TSQLQuery;
    SQLTransaction1: TSQLTransaction;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
  try
    IBConnection1.Connected := False;
    IBConnection1.DatabaseName := 'C:\TAXI.FDB';
    IBConnection1.UserName := 'SYSDBA';
    IBConnection1.Password := '12345';
    IBConnection1.Connected := True;

    SQLQuery1.SQL.Text := 'SELECT * FROM CLIENTS';
    SQLQuery1.Active := True;

    ShowMessage('Успех! Записей: ' + IntToStr(SQLQuery1.RecordCount));
  except
    on E: Exception do
      ShowMessage('Ошибка: ' + E.Message);
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
  SQLQuery1.ApplyUpdates;
  SQLTransaction1.CommitRetaining;
  ShowMessage('Изменения сохранены!');
end;

end.
