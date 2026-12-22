<div align="center">

# 💻 Programación para Irrigación

**Los mismos 42 ejercicios resueltos en tres lenguajes: QB64, Free Pascal y Delphi, cada uno con su diagrama de flujo.**

![QB64](https://img.shields.io/badge/QB64-BASIC-1d4ed8) ![Free Pascal](https://img.shields.io/badge/Free%20Pascal-3.2.2-0f766e) ![Delphi](https://img.shields.io/badge/Delphi-VCL-b91c1c) ![diagramas](https://img.shields.io/badge/diagramas-42-7c3aed)

<img src="docs/diagramas.png" alt="Diagramas de flujo de cuadrado, rectángulo, triángulo y círculo" width="820">

</div>

Material del curso de Programación de 2.º semestre de Ingeniería en Irrigación. Sirve para comparar cómo se resuelve un mismo problema en cada lenguaje.

## Los ejercicios

| Tema | Números | Ejemplos |
|---|---|---|
| Figuras geométricas | 1–6, 38 | cuadrado, círculo, rombo, polígono regular |
| Lógica y ecuaciones | 7–8 | par o impar, ecuación cuadrática |
| Estadística | 9–15, 36–37 | media, mediana, moda, ordenamientos, regresión lineal |
| Consultas de un grupo | 16–35 | edades, estaturas y promedios por sexo |
| Matrices | 39–42 | suma, resta, transpuesta, inversa |
| Extra (solo QB64) | 43–44 | normales climatológicas del SMN |

## Por dónde empezar

| Quiero… | Carpeta |
|---|---|
| leer un ejercicio suelto | [`qb64/ejercicios`](qb64/ejercicios) |
| ver la lógica antes que el código | [`diagramas_flujo`](diagramas_flujo) |
| correr el sistema con menús en Pascal | [`pascal/sistema_profe`](pascal/sistema_profe) |
| ver la versión en Delphi | [`delphi/sistema_profe`](delphi/sistema_profe) |

## Cómo correrlo

**QB64.** Instálalo con [esta guía](qb64/INSTALAR_QB64.md), abre `qb64/menus/MENU.BAS` y presiona **F5**.

**Free Pascal (Windows).** Con Free Pascal 3.2.2 en `C:\FPC\3.2.2`:

```bat
cd pascal\sistema_profe
compilar.cmd
bin\P_Sistema.exe
```

**Delphi.** Abre el proyecto de `delphi/sistema_profe` en RAD Studio y presiona **F9**.

> [!TIP]
> Si estás tomando el curso, intenta primero el ejercicio con el diagrama a la vista y compara tu código después.
