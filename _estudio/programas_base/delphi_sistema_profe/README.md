# Delphi - sistema_profe

Version Delphi VCL del sistema de programas del curso.

## Abrir en Delphi

1. Abrir RAD Studio / Delphi.
2. Elegir `File > Open Project`.
3. Abrir `P_Sistema.dpr`.
4. Ejecutar con `F9` o compilar con `Shift+F9`.

## Nota de compilacion

En este equipo `dcc32.exe` esta instalado, pero la edicion de Delphi responde:

```text
This version of the product does not support command line compiling.
```

Por eso esta version se compila desde el IDE de Delphi, no desde la terminal.

## Archivos principales

| Archivo | Contenido |
|---|---|
| `P_Sistema.dpr` | Proyecto principal |
| `U_System.pas/.dfm` | Menu principal |
| `U_Figuras.pas/.dfm` | Figuras geometricas |
| `U_Estadistica.pas/.dfm` | Estadistica |
| `U_Personas.pas/.dfm` | Personas |
| `U_Matrices.pas/.dfm` | Matrices |
| `U_Miscelaneos.pas/.dfm` | Miscelaneos |
| `U_Comun.pas` | Funciones comunes |

## Logos de portada

El formulario principal `U_System` muestra dos logos en la cabecera:

- `images (1).jpg`: Departamento de Irrigacion.
- `images.jpg`: imagen agricola/Chapingo.

Las imagenes se cargan al iniciar el sistema. El programa las busca desde la carpeta del
ejecutable hacia las carpetas superiores, por eso funciona aunque Delphi genere el `.exe` dentro
de `Win32\Debug`.

## Resumen para exponer

Este sistema concentra los 42 programas del curso en una aplicacion Delphi VCL con menu principal.
La estructura esta dividida por categorias para que sea facil explicar y demostrar:

- `U_System`: portada con logos, integrantes y menu general.
- `U_Figuras`: calcula y dibuja figuras geometricas con `TPaintBox` y `Canvas`.
- `U_Estadistica`: trabaja con datos en `TStringGrid` para mayor, menor, media, mediana, moda,
  ordenamientos, regresion lineal y desviacion estandar.
- `U_Personas`: resuelve consultas poblacionales de los programas 16 al 35 usando rejillas por
  nombre, edad, estatura y sexo.
- `U_Matrices`: realiza suma, resta, transpuesta e inversa 2x2.
- `U_Miscelaneos`: incluye numero par/impar y formula cuadratica.

Ruta sugerida de demostracion: abrir la portada, mostrar el menu, ejecutar una figura, despues un
ejercicio de estadistica, una matriz y cerrar explicando que cada modulo conserva el estilo del
profesor con formularios, botones, cajas de texto y conversiones `Val`/`Str`.
