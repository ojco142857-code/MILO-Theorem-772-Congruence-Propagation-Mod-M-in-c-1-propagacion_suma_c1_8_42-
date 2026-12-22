import Lake
open Lake DSL

package «Teorema772PropagacionSumaC1» where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib «Teorema772PropagacionSumaC1» where
  roots := #[`Teorema772PropagacionSumaC1, `Teorema772PropagacionSumaC1Verificado]
