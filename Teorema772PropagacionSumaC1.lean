import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace CuadradosMagicos3x3.Nivel3.Seccion8_42.Teorema772

/-!
Extracto formal puro del Teorema #772 del Índice Maestro de MILO
(`propagacion_suma_c1_8_42`, Sección 8.42, `FORMAL_N3/AuditoriaSeccion8_42.lean`,
líneas 56–65 y 451–461).
-/

/-- Si `M` divide a `a - b` y a `c - d`, entonces `M` divide a `(a + c) - (b + d)`. -/
theorem suma_diferencias_mod_M_8_42
    (M a b c d : ℤ)
    (hab : M ∣ a - b)
    (hcd : M ∣ c - d) :
    M ∣ (a + c) - (b + d) := by
  rcases hab with ⟨u, hu⟩
  rcases hcd with ⟨v, hv⟩
  refine ⟨u + v, ?_⟩
  linarith

/-- Teorema #772: propagación de sumas en `c = 1` simplemente central vía
`suma_diferencias_mod_M_8_42`. -/
theorem propagacion_suma_c1_8_42
    (M C0 C0' D0 D0' Dr Dr' Er Er' : ℤ)
    (hC : M ∣ C0 - C0') (hD : M ∣ D0 - D0')
    (hDr : M ∣ Dr - Dr') (hEr : M ∣ Er - Er') :
    (M ∣ (C0 + D0) - (C0' + D0')) ∧
    (M ∣ (Dr + Er) - (Dr' + Er')) ∧
    (M ∣ ((C0 + D0) + (Dr + Er)) - ((C0' + D0') + (Dr' + Er'))) := by
  have h1 := suma_diferencias_mod_M_8_42 M C0 C0' D0 D0' hC hD
  have h2 := suma_diferencias_mod_M_8_42 M Dr Dr' Er Er' hDr hEr
  exact ⟨h1, h2, suma_diferencias_mod_M_8_42 M (C0 + D0) (C0' + D0') (Dr + Er) (Dr' + Er') h1 h2⟩

#print axioms suma_diferencias_mod_M_8_42
#print axioms propagacion_suma_c1_8_42

end CuadradosMagicos3x3.Nivel3.Seccion8_42.Teorema772
