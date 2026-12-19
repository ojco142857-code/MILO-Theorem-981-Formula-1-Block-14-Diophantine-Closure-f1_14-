# Teorema #981 de MILO — Cierre Certificado del Bloque 14 de la Fórmula 1 en la Franja Aislada 6M (`f1_14`)

**Autor / Author:** Guillermo Antonio Rojas Avilés — MILO, Honda, Tolima, Colombia ([cuadradosmagicos3x3.com](https://cuadradosmagicos3x3.com/))  
**Fecha / Date:** 19 de diciembre de 2026 (hora local de Honda, Tolima)  
**Ubicación en MILO / Location in MILO:** Índice Maestro `#981`, Sección `8.55`, fuente original `FORMAL_N3/CierreAislado6M_8_55.lean` (línea 218)  
**Verificación formal / Formal verification:** Lean 4.36.0 + Mathlib (`0 sorry`, `0 sorryAx`, sin `native_decide`, `0` axiomas en el extracto puro `f1_14`, únicamente axiomas estándar en los motores y el Teorema Maestro) + verificación simbólica y aritmética exacta en SymPy.

---

## Español

### Descripción científica

El **Teorema `#981` de MILO** (`f1_14`) certifica la inexistencia de soluciones coprimas en el bloque $14$ ($140 \le j \le 149$) de la Fórmula 1 paramétrica del punto aislado $k_1 = t = m_0 = 1$ ($F = m_G = 289$, sector $17 \mid m_G$, $\neg\mathrm{IsSquare}(N_* \bmod 17)$) dentro de la franja $1 \le N_* \le 6\,034\,536$ del Nivel 3 ($N_3$) del proyecto MILO sobre cuadrados mágicos $3\times 3$ de nueve cuadrados perfectos estrictamente positivos ($+z^2 > 0$, $z \in \mathbb{Z}_{>0}$, ocho sumas mágicas iguales y primitividad).

Para cada índice $j \in \{140, 141, \dots, 149\}$, la Fórmula 1 define el parámetro entero impar
$$g(j) = \frac{83\,521 + (2j + 1)^2}{2} = 2j^2 + 2j + 41\,761 \in [81\,241,\; 86\,461].$$
El bloque presenta dos propiedades estructurales notables demostradas y formalizadas en este paquete:

1. **Simetría exacta módulo $289$ centrada en $j = 144$:** para todo $d \in \mathbb{Z}$,
   $$g(144 + d) = 289^2 + 2\cdot 289\,d + 2d^2 \equiv 2d^2 \pmod{289}.$$
   En particular, en $d = 0$ ($j = 144$) se tiene $g(144) = 83\,521 = 17^4$, inmediatamente excluido por la condición $17 \nmid g$.
2. **Eliminación total por la criba de residuos cuadráticos de 15 módulos:** en los $9$ índices activos ($j \ne 144$), tras la reducción algebraica exacta $K_1 \equiv 61 g \text{ o } 228 g \pmod{289}$, se evalúan $2\,700$ pares $(c, q)$ ($c \in \{61, 228\}$, $0 \le q < 150$). De ellos, $958$ exceden la cota $9K_1^2 \le g^2$, y la totalidad de los $1\,742$ pares válidos restantes es eliminada al $100\%$ por el filtro modular cuadrático `pasaQR6M` sobre los $15$ módulos $[16, 9, 5, 7, 11, 13, 19, 23, 29, 31, 37, 41, 43, 47, 53]$, sin ningún superviviente.

Además del extracto puro `f1_14` (con **0 axiomas**), el módulo `Teorema981BloqueF114Verificado.lean` formaliza cuatro motores estructurales (`formula_cerrada_y_simetria_f1_14`, `pasaQR6M_sq` + `allRange_sound`, `reduccion_mod289_raices_61_228` y el puente diofántico `cierre_diofantino_bloque_f1_14`) integrados en `teorema_981_maestro`.

### Delimitación honesta del alcance

Este paquete certifica de manera incondicional el cierre diofántico del bloque $140 \le j \le 149$ de la Fórmula 1 en la franja $1 \le N_* \le 6\,034\,536$ del punto aislado de la Sección 8.55. No cierra por sí solo el resto de los bloques de $N_3$, ni la franja $N_* \ge 6\,034\,553$, ni el problema general $9/9$ estrictamente positivo para centros con $\omega(E) \ge 4$.

### Contenido del paquete (12 archivos)

1. `Articulo_Cientifico_Teorema_981.pdf` — Artículo científico compilado en PDF.
2. `Articulo_Cientifico_Teorema_981.tex` — Fuente LaTeX del artículo científico.
3. `Demostracion_Completa_Teorema_981.pdf` — Demostración completa autocontenida en PDF.
4. `Demostracion_Completa_Teorema_981.tex` — Fuente LaTeX de la demostración completa.
5. `README.md` — Documentación científica bilingüe (este archivo).
6. `Teorema981BloqueF114.lean` — Extracto puro en Lean 4 del Teorema `#981` (`0` axiomas).
7. `Teorema981BloqueF114Verificado.lean` — Objetivo Lake con los cuatro motores estructurales y el Teorema Maestro.
8. `VERIFICACION_FINAL_LEAN.txt` — Acta de verificación formal y auditoría de axiomas.
9. `verificacion_lean_registro.txt` — Registro literal de la compilación serial en Lean 4.36.0.
10. `lakefile.lean` — Configuración del paquete Lake `Teorema981BloqueF114`.
11. `lake-manifest.json` — Manifiesto de dependencias fijado a Mathlib `v4.36.0`.
12. `lean-toolchain` — Cadena de herramientas `leanprover/lean4:v4.36.0`.

---

## English

### Scientific Overview

**Theorem `#981` of MILO** (`f1_14`) formally certifies the absence of coprime Diophantine solutions in block $14$ ($140 \le j \le 149$) of Formula 1 for the isolated point $k_1 = t = m_0 = 1$ ($F = m_G = 289$, sector $17 \mid m_G$, $\neg\mathrm{IsSquare}(N_* \bmod 17)$) across $1 \le N_* \le 6\,034\,536$ in Level 3 ($N_3$) of MILO's strictly positive $3\times 3$ magic square of squares investigation ($+z^2 > 0$, $z \in \mathbb{Z}_{>0}$, eight equal magic sums, and primitivity).

For $140 \le j \le 149$, Formula 1 simplifies to $g(j) = 2j^2 + 2j + 41\,761 \in [81\,241, 86\,461]$ with exact modulo-$289$ symmetry $g(144 + d) = 289^2 + 2\cdot 289\,d + 2d^2$. At $j = 144$, $g(144) = 83\,521 = 17^4$ is ruled out by $17 \nmid g$; for the remaining $9$ indices, all $1\,742$ valid pairs $(c, q)$ with $9K_1^2 \le g^2$ are $100\%$ eliminated by the 15-modulus quadratic residue sieve `pasaQR6M`.

### Honest Scope Delimitation

This package unconditionally certifies the Diophantine closure of block $140 \le j \le 149$ of Formula 1 within $1 \le N_* \le 6\,034\,536$ in Section 8.55. It does not by itself close $N_3$ globally or resolve the general strictly positive $9/9$ problem for centers with $\omega(E) \ge 4$.

### Verification

- **Lean 4.36.0 + Mathlib:** serial compilation (`LEAN_NUM_THREADS=1`, `-j 1`), `EXIT_CODE_1 = 0`, `EXIT_CODE_2 = 0`, `0` errors, `0` warnings, `0 sorry`, `0 sorryAx`, no `native_decide`, `0` axioms for `f1_14`, and standard axioms only for all engines and `teorema_981_maestro`.
- **SymPy:** exact symbolic and arithmetic verification (`PRUEBAS/verificar_teorema_981_sympy.py`, `TEOREMA_981_SYMPY_OK`).
