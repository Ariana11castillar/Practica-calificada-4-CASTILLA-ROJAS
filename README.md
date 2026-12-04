H. de práctica con R y puntaje en estadística

Curso:Sistematización y Métodos Estadísticos 
Docente: Mag. Elmer Leonidas Landeo Alfaro

## Autor
- **Ariana Castilla Rojas** 


## Propósito
Explorar si las horas semanales de práctica con R se asocian con el puntaje obtenido en una evaluación de estadística (sobre 20).

## Procedencia de los datos
Datos simulados de 11 estudiantes, entregados en la consigna de la práctica. 

## Estructura del proyecto
```
.
├── analisis.R
├── datos/practica.csv
├── resultados/        (se regenera; ignorada en Git)
├── README.md
├── .gitignore
└── Practica-calificada-4-CASTILLA-ROJAS.Rproj
```

## Manejo de faltantes
El registro E11 tiene `puntaje = NA`. Se trabaja solo con pares completos: **11 registros recibidos, 10 analizados**; se excluye **E11**.

## Requisitos
R (4.6.1 en esta ejecución) y RStudio. Solo se usa R base, sin paquetes adicionales.

## Pasos para reproducir
1. Clonar el repositorio: File > New Project > Version Control > Git.
2.  Abrir el proyecto desde el archivo `.Rproj`, en su raíz, con una sesión limpia de R.
3. Ejecutar en la Consola: `source("analisis.R")`
4. Verificar que se generan en `resultados/`: `resumen.csv`, `dispersion.png`, `correlacion.txt` y `sesion.txt`.

## Resultados
| Variable | n | Media | DE muestral |
|---|---|---|---|
| horas | 10 | 5,50 | 3,03 |
| puntaje | 10 | 15,30 | 2,75 |

Correlación de Pearson, bilateral, α = 0,05: **n = 10, r = 0,9406, p = 5,08 × 10⁻⁵, IC 95 % [0,7625; 0,9862]**.

## Interpretación estadística
La relación es positiva: a más horas semanales de práctica, mayor puntaje. La magnitud es fuerte (r ≈ 0,94) y el diagrama de dispersión muestra una forma aproximadamente lineal. Como p < 0,05, se **rechaza H0 (ρ = 0)**: hay evidencia de correlación lineal. Con n = 10 el intervalo de confianza es amplio, por lo que la estimación es poco precisa. Los datos son simulados y el diseño es observacional: se describe una asociación, no causalidad, y no se generaliza a otras poblaciones.

## Verificación de la activación de Git
- Verificó: Ariana Castilla Rojas.
- Cómo: en Tools > Global Options > Git/SVN se activó la interfaz de control de versiones y RStudio detectó `C:/Program Files/Git/bin/git.exe`. En la pestaña Terminal, `git --version` respondió `git version 2.56.1.windows.2`. Al abrir el proyecto apareció la pestaña Git, con la rama activa `main`.

## Verificación de reproducibilidad
- Commit ejecutado en clon nuevo: `[`c7d9888d2a6e721de265a6a8b89f104b3225bb53`]`
- Commit final entregado: ` último commit de `main` (ver historial del repositorio)`
- Valores obtenidos: n = 10; r = 0,9406

## Colaboración (ramas y pull requests)
- Rama `analisis`: script, datos y `.gitignore`. PR 1: https://github.com/Ariana11castillar/Practica-calificada-4-CASTILLA-ROJAS/pull/1
- Rama `documentacion`: este README. PR 2: https://github.com/Ariana11castillar/Practica-calificada-4-CASTILLA-ROJAS/pull/2
- Observación del PR 1: `resultados/` aparecía como carpeta sin seguimiento. Se atendió en el commit `177509e`, que la agregó al `.gitignore`.
- Observación del PR 2: el README debía aclarar que el proyecto se abre desde el `.Rproj` en su raíz y faltaba completar los hashes de verificación. Se atendió completando los hashes tras la prueba en clon nuevo y ajustando los pasos de reproducción.

## Respuestas individuales — Ariana Castilla Rojas
**1. ¿Qué información permite repetir el análisis con los mismos datos y qué habría que hacer para estudiar la misma pregunta con datos nuevos?**

Para repetir el análisis con los mismos datos, otra persona necesita: (a) el archivo original `datos/practica.csv` (11 registros con id, horas y puntaje, donde E11 tiene `NA`); (b) el script `analisis.R`, que lee el archivo con una ruta relativa y siempre aplica las mismas reglas (pares completos, horas ≥ 0, puntaje entre 0 y 20); (c) la versión de R y de la sesión, guardada en `resultados/sesion.txt`; y (d) los pasos de este README. Con eso debe obtener los mismos resultados: 11 registros recibidos, 10 analizados (se excluye E11), n = 10 y r = 0,9406.

Para estudiar la misma pregunta con datos nuevos habría que recolectar una muestra nueva con las mismas variables y definiciones (horas semanales de práctica y puntaje sobre 20), guardarla en un CSV con las mismas columnas sin tocar el original, verificar identificadores y rangos y volver a ejecutar el script. Los resultados serían distintos, y convendría una muestra mayor que 10 para un intervalo más preciso.

**2. ¿Qué diferencia hay entre un commit y un pull request, y cómo ayuda la revisión a detectar un problema concreto de reproducibilidad?**

Un commit es una foto guardada de los cambios en el historial de una rama, con un mensaje que explica qué se hizo. Un pull request es una solicitud para unir los cambios de una rama (como `analisis` o `documentacion`) con `main`; permite que otra persona los revise y comente antes de integrarlos.

La revisión ayuda a detectar problemas de reproducibilidad. En mi pull request #1, la revisión mostró que la carpeta `resultados/` aparecía como archivo sin seguimiento y debía estar en el `.gitignore`, porque se regenera al ejecutar el código. Otro ejemplo es detectar una ruta absoluta (`C:/Users/...`) que solo funciona en un computador.
