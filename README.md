# Teorema #772 de MILO — Propagación de congruencias módulo $M$ en la rama $c = 1$ simplemente central (`propagacion_suma_c1_8_42`)

**Autor:** Guillermo Antonio Rojas Avilés — MILO, Honda, Tolima, Colombia ([https://cuadradosmagicos3x3.com/](https://cuadradosmagicos3x3.com/))  
**Sección:** Sección 8.42 (`AuditoriaSeccion8_42.lean`, Nivel $N_3$, rama $c = 1$ simplemente central)  
**Fuente en MILO:** `FORMAL_N3/AuditoriaSeccion8_42.lean` (líneas 56–65 y 451–461)  
**Verificación formal:** Lean 4.36.0 + Mathlib (`v4.36.0`, `0 sorry`, `0 sorryAx`, sin `native_decide`, únicamente axiomas estándar) y SymPy 1.14.0.

---

## Resumen científico (Español)

En el problema abierto del cuadrado mágico $3 \times 3$ de nueve cuadrados perfectos estrictamente positivos ($+z^2 > 0$, $z \in \mathbb{Z}_{>0}$, ocho sumas mágicas iguales y primitividad), la posición *simplemente central* de la rama $c = 1$ en el Nivel $N_3$ (Sección 8.38) vincula las coordenadas enteras $(C_0, D_0, D_r, E_r)$ mediante las relaciones lineales
$$W D_r = T D_0 + K C_0, \qquad W E_r = T D_0 - K C_0,$$
de donde surge la identidad $W^2(D_r^2 - E_r^2) = 4 T K C_0 D_0$ y su obstrucción módulo $M$.

El **Teorema #772 de MILO (`propagacion_suma_c1_8_42`)** establece que si $M$ divide a las cuatro diferencias $C_0 - C_0'$, $D_0 - D_0'$, $D_r - D_r'$ y $E_r - E_r'$, entonces $M$ divide también a las diferencias de las sumas parciales $(C_0 + D_0) - (C_0' + D_0')$ y $(D_r + E_r) - (D_r' + E_r')$, así como a la diferencia de la suma total.

Además del extracto oficial, `Teorema772PropagacionSumaC1Verificado.lean` formaliza cuatro motores estructurales y un Teorema Maestro:
1. **Motor 1 (`combinacion_lineal_mod_M_772`):** compatibilidad de la congruencia módulo $M$ con combinaciones lineales enteras arbitrarias $x a + y c$, diferencias y múltiplos.
2. **Motor 2 (`acoplamiento_simplemente_central_772`):** derivación formal de $W(D_r + E_r) = 2 T D_0$, $W(D_r - E_r) = 2 K C_0$, $W^2(D_r^2 - E_r^2) = 4 T K C_0 D_0$ y propagación directa desde $D_0$ y $C_0$ hacia $W(D_r \pm E_r)$.
3. **Motor 3 (`propagacion_multiplicativa_772`):** propagación multiplicativa ($M \mid a c - b d$ y $M \mid a^2 - b^2$).
4. **Motor 4 (`testigos_y_necesidad_772`):** testigo explícito con $M = 17$, necesidad de las hipótesis y falsedad del recíproco ($M = 5$).

### Delimitación honesta del alcance
El Teorema #772 es una herramienta de transporte aritmético válida para enteros arbitrarios y aplicada en la rama $c = 1$ simplemente central. No cierra por sí solo las configuraciones abiertas de $c = 1$, el Nivel $N_3$ ni el problema general $9/9$ con $\omega(E) \ge 4$.

---

## Scientific Summary (English)

In the open $3 \times 3$ magic square of strictly positive distinct integer squares problem ($+z^2 > 0$, $z \in \mathbb{Z}_{>0}$, eight equal magic sums, primitivity), the *singly central* position of the $c = 1$ branch in Level $N_3$ (Section 8.38) couples integer coordinates $(C_0, D_0, D_r, E_r)$ via $W D_r = T D_0 + K C_0$ and $W E_r = T D_0 - K C_0$, yielding $W^2(D_r^2 - E_r^2) = 4 T K C_0 D_0$.

**MILO Theorem #772 (`propagacion_suma_c1_8_42`)** proves that if $M$ divides each of $C_0 - C_0'$, $D_0 - D_0'$, $D_r - D_r'$, and $E_r - E_r'$, then $M$ also divides the partial-sum differences $(C_0 + D_0) - (C_0' + D_0')$ and $(D_r + E_r) - (D_r' + E_r')$, as well as the total-sum difference. Together with the four structural engines in `Teorema772PropagacionSumaC1Verificado.lean` (arbitrary integer linear combinations, exact singly-central coupling, multiplicative/square propagation, and explicit witnesses/counterexamples), this provides a verified modular transport toolkit.

### Honest Scope Delimitation
Theorem #772 is an arithmetic transport result applied in the $c = 1$ singly-central branch. It does not by itself close the open $c = 1$ configurations, Level $N_3$, or the general $9/9$ problem with $\omega(E) \ge 4$.

---

## Contenido del paquete (12 archivos exactos)

| Archivo | Descripción |
| :--- | :--- |
| `Articulo_Cientifico_Teorema_772.pdf` / `.tex` | Artículo científico autocontenido (A4, márgenes `2.5 cm`, flujo continuo). |
| `Demostracion_Completa_Teorema_772.pdf` / `.tex` | Demostración completa paso a paso con tablas y testigos verificados. |
| `Teorema772PropagacionSumaC1.lean` | Extracto formal puro del Teorema `#772` (`propagacion_suma_c1_8_42`). |
| `Teorema772PropagacionSumaC1Verificado.lean` | Objetivo Lake con Motores 1–4, Teorema Maestro y `#print axioms`. |
| `VERIFICACION_FINAL_LEAN.txt` | Resumen de certificación formal en Lean 4.36.0 + Mathlib. |
| `verificacion_lean_registro.txt` | Registro completo de salida del compilador Lean 4.36.0. |
| `lakefile.lean`, `lake-manifest.json`, `lean-toolchain` | Configuración reproducible de Lake y Lean 4.36.0 (`v4.36.0`). |
| `README.md` | Esta documentación científica bilingüe. |
