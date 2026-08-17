# Sistema 4A - Free Pascal

Version principal del proyecto en Free Pascal, estilo profesor.

- Menu por terminal.
- Captura de datos por teclado en la consola.
- Figuras y resultados graficos con la unit `Graph`.
- Ventana grafica fija en modo `VGA/VGAHi` de 640x480 para que no se abra casi a pantalla completa.

## Archivos principales

| Archivo | Contenido |
|---|---|
| `P_Sistema.pas` | Programa principal y menus |
| `U_Comun.pas` | Lectura, conversiones, ventana grafica |
| `U_Figuras.pas` | Figuras geometricas |
| `U_Estadistica.pas` | Estadistica |
| `U_Personas.pas` | Consultas de personas |
| `U_Matrices.pas` | Matrices |
| `U_Miscelaneos.pas` | Par/impar y formula cuadratica |
| `Console.pas`, `Librerias.pas` | Unidades auxiliares del profesor |

## Compilar

```bat
compilar.cmd
```

o manualmente:

```bat
C:\FPC\3.2.2\bin\i386-Win32\fpc.exe -O2 -FEbin -FUbin P_Sistema.pas
```

## Ejecutar

```bat
bin\P_Sistema.exe
```

Al elegir una figura, el programa pide datos en la consola y abre una ventana grafica compacta para dibujar.
