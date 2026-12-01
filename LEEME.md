# Fichas de ejercicios · Álgebra (plantilla `cuestas`)

39 fichas de dos páginas (A4), una por capítulo del libro, en el orden de `main.tex`.
Destino: alumnos de colegio. Misma paleta, tipografías (Times + Gill Sans) y notación que el libro.

## Estructura de cada ficha
- **Página 1:** cabecera (banda azul noche, número de ficha, Parte), datos del alumno
  (apellidos y nombres, N.º, grado, sección, fecha, nota), propósito,
  **1 · Lo esencial** (recuadros de teoría y fórmulas), **2 · Aprende con un ejemplo**
  (dos ejemplos resueltos paso a paso) y cierre «Para recordar».
- **Página 2:** **3 · Practico**: 6 ejercicios abiertos (nivel básico, con espacio para resolver),
  3 de opción múltiple de nivel intermedio, 3 de nivel avanzado tipo admisión, un **Reto** y
  las **claves invertidas** al pie.

Los ejercicios mezclan propuestos del libro (con su rótulo UNI/UNMSM/UNALM/UNAC) y problemas
nuevos. Todas las respuestas se verificaron por cálculo (sympy).

## Cómo compilar
- **Overleaf:** sube `cuestas-ficha.sty` y la ficha `.tex`; compila con pdfLaTeX.
  La cabecera usa TikZ `remember picture`: si no aparece, recompila una vez más.
- **Local:** `./compilar.sh` (todas + cuadernillo) o `./compilar.sh F22-valor-absoluto.tex`.
- Paquetes: `newtx`, `gillius2`, `tcolorbox`, `tikz`, `xstring`, `babel-spanish`.

## Macros principales (`cuestas-ficha.sty`)
| Macro | Uso |
|---|---|
| `\ficha{NN}{Título}{Parte}{Propósito}` | Datos de la ficha (antes de `\begin{document}`) |
| `\cabecera` | Banda superior + datos del alumno + propósito |
| `\bloque{N}{TÍTULO}{subtítulo}` | Título de sección numerado |
| `\begin{concepto}{Título}` | Recuadro de teoría |
| `\formula{...}` | Fórmula destacada (modo matemático) |
| `\begin{puntos} \item` | Viñetas del libro |
| `\begin{cuidado}` | «Error frecuente» |
| `\begin{ejemplo}[Etiqueta]{Enunciado}` + `\estrategia`, `\paso{n}`, `\rpta{}` | Ejemplo resuelto |
| `\recuerda{...}` | Cierre de la página 1 (salta a la página 2) |
| `\nivel{1/2/3}{instrucción}` | Rótulo básico / intermedio / avanzado |
| `\begin{abiertas}[espacio] \abierta{...}` | Ejercicios abiertos en dos columnas |
| `\opcion[cols]{UNI}{nivel}{enunciado}{\alt{a}{..} & ...}` | Opción múltiple |
| `\begin{reto}` | Problema reto |
| `\claves{\cl{1}{..}\cl{2}{..}}` | Claves invertidas al pie |

Notación del libro disponible: `\ab`, `\ce`, `\ac`, `\ca` (intervalos), `\me` (máximo entero),
`\sen`, `\tg`, `\Dom`, `\Ran`, `\mcd`, `\mcm`, `\grado`.
Títulos de más de 48 caracteres se reducen solos para caber en la banda.

## Observación sobre el libro
Capítulo 6 (Números racionales), propuesto «Si a/b = 0.(ab), con a y b cifras distintas de cero…»:
la clave registrada es E (1 par), pero ningún par de cifras cumple la igualdad (respuesta 0, alternativa A).
No se usó en las fichas; conviene revisarlo en `verifica_cuestas.py`.
