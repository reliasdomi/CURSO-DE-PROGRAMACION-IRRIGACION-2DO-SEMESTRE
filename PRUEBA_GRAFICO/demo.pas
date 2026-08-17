program DemoUnaVentana;

{ Demo: TODO en una sola ventana grafica.
  Texto (entrada/salida) + dibujo en el mismo lienzo.
  Compatible FreePascal y Turbo Pascal (unit Graph / BGI).

  4A - Curso de Programacion Irrigacion 2do Semestre }

uses
  Graph, Crt;

var
  gd, gm: Integer;
  nombre: string;
  lado, i: Integer;
  cx, cy: Integer;

{ Lee una linea de texto dibujando dentro del modo grafico.
  No usa la consola: muestra cada tecla en pantalla grafica. }
function LeerTexto(x, y: Integer): string;
var
  s: string;
  c: Char;
begin
  s := '';
  repeat
    c := ReadKey;
    if c = #8 then            { Backspace }
    begin
      if Length(s) > 0 then
      begin
        Delete(s, Length(s), 1);
        { Borrar redibujando barra de fondo }
        SetFillStyle(SolidFill, Black);
        Bar(x, y, x + 300, y + 16);
        SetColor(White);
        OutTextXY(x, y, s);
      end;
    end
    else if c <> #13 then     { No Enter }
    begin
      s := s + c;
      SetColor(White);
      OutTextXY(x, y, s);
    end;
  until c = #13;              { Enter termina }
  LeerTexto := s;
end;

{ Lee un numero entero dibujado en pantalla grafica }
function LeerEntero(x, y: Integer): Integer;
var
  s: string;
  code: Integer;
  n: Integer;
begin
  s := LeerTexto(x, y);
  Val(s, n, code);
  if code <> 0 then n := 100;   { valor por defecto si invalido }
  LeerEntero := n;
end;

begin
  { --- Abrir ventana grafica (autodetecta driver) --- }
  gd := Detect;
  InitGraph(gd, gm, '');
  if GraphResult <> grOk then
  begin
    Writeln('Error al iniciar modo grafico');
    Halt(1);
  end;

  { --- TODO dentro de la ventana grafica, sin consola --- }
  SetBkColor(Black);
  ClearDevice;

  SetColor(Yellow);
  OutTextXY(20, 20, 'DEMO PASCAL - UNA SOLA VENTANA (texto + dibujo)');

  SetColor(LightGreen);
  OutTextXY(20, 60, 'Tu nombre y Enter:');
  nombre := LeerTexto(220, 60);

  SetColor(LightGreen);
  OutTextXY(20, 90, 'Tamano figura (10-200) y Enter:');
  lado := LeerEntero(280, 90);
  if lado < 10 then lado := 10;
  if lado > 200 then lado := 200;

  { --- Dibujo en el mismo lienzo --- }
  cx := GetMaxX div 2;
  cy := GetMaxY div 2 + 40;

  SetColor(White);
  OutTextXY(20, 130, 'Hola ' + nombre + '! Dibujando...');

  { Rectangulo }
  SetColor(LightCyan);
  Rectangle(cx - lado, cy - lado div 2, cx + lado, cy + lado div 2);

  { Circulo }
  SetColor(LightRed);
  Circle(cx, cy, lado div 2);

  { Lineas radiales de color }
  for i := 0 to 11 do
  begin
    SetColor((i mod 14) + 1);
    Line(cx, cy,
         cx + Round(lado * 1.5 * Cos(i * Pi / 6)),
         cy + Round(lado * 1.5 * Sin(i * Pi / 6)));
  end;

  { Relleno triangulo }
  SetFillStyle(SolidFill, LightMagenta);
  SetColor(LightMagenta);
  Bar(cx - 8, cy - lado - 30, cx + 8, cy - lado - 10);

  SetColor(Yellow);
  OutTextXY(20, GetMaxY - 30, 'Presiona cualquier tecla para salir...');

  ReadKey;
  CloseGraph;
end.
