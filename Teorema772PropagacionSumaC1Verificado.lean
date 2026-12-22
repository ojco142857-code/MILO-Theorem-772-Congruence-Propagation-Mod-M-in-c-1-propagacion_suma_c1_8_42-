import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Teorema772PropagacionSumaC1

namespace CuadradosMagicos3x3.Nivel3.Seccion8_42.Teorema772

/-!
Objetivo Lake verificado del Teorema #772 de MILO (`propagacion_suma_c1_8_42`):
integra el extracto oficial con cuatro motores estructurales y el Teorema Maestro.
-/

/-- Motor 1: la congruencia módulo `M` es compatible con combinaciones lineales enteras
arbitrarias: si `M ∣ a - b` y `M ∣ c - d`, entonces `M ∣ (x a + y c) - (x b + y d)`
para todo `x, y ∈ ℤ` (en particular sumas, diferencias y múltiplos). -/
theorem combinacion_lineal_mod_M_772
    (M a b c d x y : ℤ) (hab : M ∣ a - b) (hcd : M ∣ c - d) :
    M ∣ (x * a + y * c) - (x * b + y * d) ∧
    M ∣ (a - c) - (b - d) ∧
    M ∣ x * a - x * b := by
  rcases hab with ⟨u, hu⟩
  rcases hcd with ⟨v, hv⟩
  refine ⟨⟨x * u + y * v, ?_⟩, ⟨u - v, ?_⟩, ⟨x * u, ?_⟩⟩
  · linear_combination x * hu + y * hv
  · linear_combination hu - hv
  · linear_combination x * hu

/-- Motor 2: acoplamiento exacto con la rama `c = 1` simplemente central
(`W Dr = T D0 + K C0`, `W Er = T D0 - K C0`, Sección 8.38): identidades de suma,
diferencia y producto, y propagación módulo `M` de `D0 ↦ W (Dr + Er)` y
`C0 ↦ W (Dr - Er)` entre dos configuraciones con los mismos `W, T, K`. -/
theorem acoplamiento_simplemente_central_772
    (M W T K C0 C0' D0 D0' Dr Dr' Er Er' : ℤ)
    (hDr : W * Dr = T * D0 + K * C0) (hEr : W * Er = T * D0 - K * C0)
    (hDr' : W * Dr' = T * D0' + K * C0') (hEr' : W * Er' = T * D0' - K * C0') :
    W * (Dr + Er) = 2 * T * D0 ∧
    W * (Dr - Er) = 2 * K * C0 ∧
    W ^ 2 * (Dr ^ 2 - Er ^ 2) = 4 * T * K * C0 * D0 ∧
    (M ∣ D0 - D0' → M ∣ W * (Dr + Er) - W * (Dr' + Er')) ∧
    (M ∣ C0 - C0' → M ∣ W * (Dr - Er) - W * (Dr' - Er')) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linear_combination hDr + hEr
  · linear_combination hDr - hEr
  · linear_combination (W * Dr + T * D0 + K * C0) * hDr - (W * Er + T * D0 - K * C0) * hEr
  · rintro ⟨u, hu⟩
    exact ⟨2 * T * u, by linear_combination hDr + hEr - hDr' - hEr' + 2 * T * hu⟩
  · rintro ⟨v, hv⟩
    exact ⟨2 * K * v, by linear_combination hDr - hEr - hDr' + hEr' + 2 * K * hv⟩

/-- Motor 3: propagación multiplicativa: si `M ∣ a - b` y `M ∣ c - d`, entonces
`M ∣ a c - b d` y `M ∣ a^2 - b^2` (la congruencia módulo `M` es un ideal bilátero). -/
theorem propagacion_multiplicativa_772
    (M a b c d : ℤ) (hab : M ∣ a - b) (hcd : M ∣ c - d) :
    M ∣ a * c - b * d ∧ M ∣ a ^ 2 - b ^ 2 := by
  rcases hab with ⟨u, hu⟩
  rcases hcd with ⟨v, hv⟩
  refine ⟨⟨a * v + d * u, ?_⟩, ⟨(a + b) * u, ?_⟩⟩
  · linear_combination a * hv + d * hu
  · linear_combination (a + b) * hu

/-- Motor 4: testigo explícito con `M = 17` y necesidad de las hipótesis: si se omite
`M ∣ C0 - C0'` la conclusión falla, y el recíproco del Teorema #772 es falso. -/
theorem testigos_y_necesidad_772 :
    ((17 : ℤ) ∣ 35 - 1 ∧ (17 : ℤ) ∣ 52 - 1 ∧ (17 : ℤ) ∣ 20 - 3 ∧ (17 : ℤ) ∣ 40 - 6 ∧
      (17 : ℤ) ∣ (35 + 52) - (1 + 1) ∧ (17 : ℤ) ∣ (20 + 40) - (3 + 6) ∧
      (17 : ℤ) ∣ ((35 + 52) + (20 + 40)) - ((1 + 1) + (3 + 6))) ∧
    (¬ (5 : ℤ) ∣ 1 - 0 ∧ ¬ (5 : ℤ) ∣ (1 + 0) - (0 + 0)) ∧
    ((5 : ℤ) ∣ (1 + 4) - (0 + 0) ∧ ¬ (5 : ℤ) ∣ 1 - 0 ∧ ¬ (5 : ℤ) ∣ 4 - 0) := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> norm_num

/-- Teorema Maestro del paquete #772: unifica el Teorema #772 oficial con los Motores 1–4. -/
theorem teorema_772_maestro :
    (∀ M C0 C0' D0 D0' Dr Dr' Er Er' : ℤ,
      M ∣ C0 - C0' → M ∣ D0 - D0' → M ∣ Dr - Dr' → M ∣ Er - Er' →
      (M ∣ (C0 + D0) - (C0' + D0')) ∧
      (M ∣ (Dr + Er) - (Dr' + Er')) ∧
      (M ∣ ((C0 + D0) + (Dr + Er)) - ((C0' + D0') + (Dr' + Er')))) ∧
    (∀ M a b c d x y : ℤ, M ∣ a - b → M ∣ c - d →
      M ∣ (x * a + y * c) - (x * b + y * d) ∧ M ∣ (a - c) - (b - d) ∧ M ∣ x * a - x * b) ∧
    (∀ M W T K C0 C0' D0 D0' Dr Dr' Er Er' : ℤ,
      W * Dr = T * D0 + K * C0 → W * Er = T * D0 - K * C0 →
      W * Dr' = T * D0' + K * C0' → W * Er' = T * D0' - K * C0' →
      W * (Dr + Er) = 2 * T * D0 ∧ W * (Dr - Er) = 2 * K * C0 ∧
      W ^ 2 * (Dr ^ 2 - Er ^ 2) = 4 * T * K * C0 * D0 ∧
      (M ∣ D0 - D0' → M ∣ W * (Dr + Er) - W * (Dr' + Er')) ∧
      (M ∣ C0 - C0' → M ∣ W * (Dr - Er) - W * (Dr' - Er'))) ∧
    (∀ M a b c d : ℤ, M ∣ a - b → M ∣ c - d → M ∣ a * c - b * d ∧ M ∣ a ^ 2 - b ^ 2) :=
  ⟨propagacion_suma_c1_8_42, combinacion_lineal_mod_M_772,
   acoplamiento_simplemente_central_772, propagacion_multiplicativa_772⟩

#print axioms suma_diferencias_mod_M_8_42
#print axioms propagacion_suma_c1_8_42
#print axioms combinacion_lineal_mod_M_772
#print axioms acoplamiento_simplemente_central_772
#print axioms propagacion_multiplicativa_772
#print axioms testigos_y_necesidad_772
#print axioms teorema_772_maestro

end CuadradosMagicos3x3.Nivel3.Seccion8_42.Teorema772
