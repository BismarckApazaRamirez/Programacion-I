unit AplicacionU1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, UDigito;

type

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button10: TButton;
    Button11: TButton;
    Button12: TButton;
    Button2: TButton;
    Button3: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button8: TButton;
    Button9: TButton;
    Label2: TLabel;
    resultado: TEdit;
    Reiniciar: TButton;
    Valor: TEdit;
    Label1: TLabel;
    procedure Button10Click(Sender: TObject);
    procedure Button11Click(Sender: TObject);
    procedure Button12Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
    procedure Button6Click(Sender: TObject);
    procedure Button7Click(Sender: TObject);
    procedure Button8Click(Sender: TObject);
    procedure Button9Click(Sender: TObject);
    procedure DigitoChange(Sender: TObject);
    procedure ReiniciarClick(Sender: TObject);
    procedure ResultadoChange(Sender: TObject);
    procedure ValorChange(Sender: TObject);
  private

  public
  end;

var
  Form1: TForm1;
  X:Natural;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.ResultadoChange(Sender: TObject);
begin

end;

procedure TForm1.ValorChange(Sender: TObject);
begin
end;

procedure TForm1.ReiniciarClick(Sender: TObject);  //Reiniciar
begin
  valor.Clear;
  resultado.Clear;
  valor.setFocus;
end;

procedure TForm1.Button1Click(Sender: TObject);  //Registrar
begin
  X:=Natural.crear();
  X.setNum(StrToInt(Valor.text));
  Valor.text:=IntToStr(X.getNum());
end;

procedure TForm1.Button10Click(Sender: TObject);  //Ejercicio 8
begin
  resultado.text:='El digito Mayor es: ' + IntToStr(X.mayor());
end;

procedure TForm1.Button11Click(Sender: TObject);  //Ejercicio 9
begin
  resultado.text:='El digito Menor es: ' + IntToStr(X.menor());
end;

procedure TForm1.Button12Click(Sender: TObject);  //Cerrar
begin
  Close;
end;

procedure TForm1.Button2Click(Sender: TObject);  //Ejercici 1
var
  sDig,spos:string;
  Dig,Pos,cn:integer;
begin
  if Assigned(X) then
  begin
    cn:=length(IntToStr(X.getNum()));

    //Digito a Insertar
    sDig:=InputBox('Insertar Digito','Ingrese el Digito','');
    Dig:=StrToInt(sDig);

    //Posicion a Insertar
    sPos:=InputBox('Posicion','Ingrese la posicion','');
    Pos:=StrToInt(sPos);

    //Limite para la Posicion
    if (StrToInt(sPos) <= cn+1) then
    begin
      resultado.text:='El Digito '+ sDig +' ha sido insertado en la posicion '+ sPos +' : ' +IntToStr(X.insertar(Dig,Pos,cn));
    end
    else
    begin
      ShowMessage('Posicion fuera de rango...');
    end;
  end
  else
  begin
    ShowMessage('Primero debe Registrar el valor.');
  end;
end;

procedure TForm1.Button3Click(Sender: TObject);  //Ejercicio 2
var
  spos:string;
  Pos,n:integer;
begin
   n:=length(IntToStr(X.getNum()));
  //Posicion a Insertar
  sPos:=InputBox('Posicion','Ingrese la Posicion del Digito que quiere Obtener','');
  Pos:=StrToInt(sPos);

  //Limite para la Posicion
  if (StrToInt(sPos) > 0) and (StrToInt(sPos) < n+1) then
  begin
    resultado.text:='En la Posicion ' + sPos + ' se obtuvo el Digito: ' + IntToStr(X.obtener(pos));
  end
  else
  begin
    ShowMessage('Posicion fuera de rango...');
  end;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  X:=Natural.crear();
  X.setNum(StrToInt(Valor.text));
  Valor.text:=IntToStr(X.getNum());
end;

procedure TForm1.Button5Click(Sender: TObject);  //Ejercicio 3
var
  sDig:string;
  Dig,W,Y:integer;
  S:boolean;
begin
  W:=X.getNum(); S:=false;
  sDig:=InputBox('Eliminar','Ingrese un Digito','');
  Dig:=StrToInt(sDig);

  //Verificar si el digito existe
  repeat
    Y:=W mod 10;
    if Y = Dig then
    begin
      S:=true;
      W:=0;
    end;
    W:=W div 10;
  until(W = 0);

  if S then
  begin
    resultado.text:='Digito ' + sDig + ' eliminado. El nuevo Numero es: ' + IntToStr(X.eliminar(Dig));
  end
  else
  begin
    resultado.text:='El Digito ' + sDig + ' No existe. El Numero sigue siendo: ' + IntToStr(X.getNum());
  end;
end;

procedure TForm1.Button6Click(Sender: TObject);  //Ejercicio 4
begin
  resultado.text:='El Numero ' + IntToStr(X.getNum()) + ' tiene ' + IntToStr(X.cantidad()) + ' Digitos';
end;

procedure TForm1.Button7Click(Sender: TObject);  //Ejercicio 5
begin
  resultado.text:='La suma de todo los digitos es: ' + IntToStr(X.sumar());
end;

procedure TForm1.Button8Click(Sender: TObject);  //Ejercicio 6
begin
  resultado.text:='Hay '+ IntToStr(X.pares()) +' digito pares';
end;

procedure TForm1.Button9Click(Sender: TObject);  //Ejercicio 7
begin
  resultado.text:='Hay '+ IntToStr(X.impares()) +' digito impares';
end;

procedure TForm1.DigitoChange(Sender: TObject);
begin

end;

end.

