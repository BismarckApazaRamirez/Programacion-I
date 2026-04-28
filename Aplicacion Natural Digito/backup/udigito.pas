unit UDigito;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils;
type

  { Natural }

  Natural = class
    private
      Num:integer;
    public
      constructor crear();
      procedure setNum(n1:integer);
      function getNum():integer;
      function insertar(Dig,Pos,cn:integer):integer;
      function obtener(Pos:integer):integer;
      function eliminar(Dig:integer):integer;
      function cantidad():integer;
      function sumar():integer;
      function pares():integer;
      function impares():integer;
      function mayor():integer;
      function menor():integer;

  end;

implementation

{ Natural }

constructor Natural.crear();
begin
  Num:=0;
end;

procedure Natural.setNum(n1:integer);
begin
  Num:=n1;
end;

function Natural.getNum(): integer;
begin
  result:=Num;
end;

function Natural.insertar(Dig,Pos,cn:integer):integer;  //Ejercicio 1 (E1)
var
  a,aux,ins:integer;
  inv,i:integer;
begin
  a:=Num; ins:=0; inv:=0;
  //Insertar el Digito
  repeat
    aux:=a mod 10;
    if cn = pos then
    begin
      ins:=ins * 10 + aux;
      ins:=ins * 10 + Dig;
      cn:=cn-1;
    end
    else
    begin
      ins:=ins * 10 + aux;
      cn:=cn - 1;
    end;
    a:=a div 10;
  until(a = 0);

  //Invertir el Numero
  repeat
    i:=ins mod 10;
    inv:=inv * 10 + i ;
    ins:=ins div 10;
  until(ins = 0);
  result:=inv;
end;

function Natural.obtener(Pos:integer): integer;  //Ejercicio 2 (E2)
var
  a,b:integer;
  aux,inv,c:integer;  //Invertir
begin
  a:=Num; inv:=0; c:=1;
  repeat
    aux:=Num mod 10;
    inv:=inv * 10 + aux ;
    Num:=Num div 10;
  until(Num = 0);

  repeat
    a:=inv mod 10;
    if c = Pos then
    begin
      b:=a;
      inv:=0;
    end
    else
    begin
      c:=c+1;
    end;
    inv:=inv div 10;
  until(inv = 0);
  result:=b;
end;

function Natural.eliminar(Dig:integer): integer;  //Ejercicio 3 (E3)
var
  a,b,c,aux:integer;
begin
  aux:=Num; b:=0; c:=1;
  repeat
    a:=aux mod 10;
    if a = Dig then
    else
    begin
      b:=a * c + b;
      c:=c * 10;
    end;
    aux:=aux div 10;
  until(aux = 0);
  result:=b;
end;

function Natural.cantidad(): integer;  //Ejercicio 4 (E4)
var
  n:integer;
begin
  n:=Length(IntToStr(getNum));
  result:=n;
end;

function Natural.sumar(): integer;  //Ejercicio 5 (E5)
var
  a,sm:integer;
begin
  a:=Num; sm:=0;
  repeat
    sm:=sm + (a mod 10);
    a:=a div 10;
  until(a=0);
  result:=sm;
end;

function Natural.pares(): integer;  //Ejercicio 6 (E6)
var
  a,c:integer;
begin
  a:=Num; c:=0;
  repeat
    if ((a mod 10) mod 2=0) then
    begin
      c:=c+1;
    end;
    a:=a div 10;
  until(a = 0);
  result:=c;
end;

function Natural.impares(): integer;  //Ejercicio 7 (E7)
var
  a,c:integer;
begin
  a:=Num; c:=0;
  repeat
    if ((a mod 10) mod 2 <> 0) then
    begin
      c:=c+1;
    end;
    a:=a div 10;
  until(a = 0);
  result:=c;
end;

function Natural.mayor(): integer;  //Ejercicio 8 (E8)
var
  a,b,c:integer;
begin
  a:=Num; c:=0;
  repeat
    b:=a mod 10;
    if b > c then
    begin
      c:=b;
    end;
    a:=a div 10;
  until(a = 0);
  result:=c;
end;

function Natural.menor(): integer; //Ejercicio 9 (E9)
var
  a,b,c:integer;
begin
  a:=Num; c:=9;
  repeat
    b:=a mod 10;
    if b < c then
    begin
      c:=b;
    end;
    a:=a div 10;
  until(a = 0);
  result:=c;
end;

end.

